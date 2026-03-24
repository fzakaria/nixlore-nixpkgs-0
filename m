From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.duct-py: fix build
Date: Tue, 24 Mar 2026 19:40:55 +0000
Message-ID: <502906.c4120894615@nixpkgs.nixlore.dev>
In-Reply-To: <502906@nixpkgs.nixlore.dev>
References: <502906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502906#issuecomment-4120894615
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shot in the dark: IIRC the failing test is the one that requires `ps`. Maybe this is because the ps implementation on darwin is a different one than on Linux?

https://github.com/NixOS/nixpkgs/blob/0172dbc5c52b9edebb5f0cf362d76f54ed084273/pkgs/top-level/unixtools.nix#L190-L194
