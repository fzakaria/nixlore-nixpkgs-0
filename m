From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.138.0 -> 1.122.17
Date: Wed, 01 Apr 2026 10:58:08 +0000
Message-ID: <505525.c4169243288@nixpkgs.nixlore.dev>
In-Reply-To: <505525@nixpkgs.nixlore.dev>
References: <505525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505525#issuecomment-4169243288
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can set `passthru.updateScript = nix-update-script { };` to use nix-update directly, it has a 'latest version' compare feature. cc @Shawn8901
