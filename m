From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats.plist: init
Date: Sun, 05 Oct 2025 14:08:29 +0000
Message-ID: <448839.c3369083867@nixpkgs.nixlore.dev>
In-Reply-To: <448839@nixpkgs.nixlore.dev>
References: <448839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448839#issuecomment-3369083867
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like `lib.generators.toPlist` is doing something weird with paths:

https://github.com/NixOS/nixpkgs/blob/7c0c45eb77ff6233305ed54ac592ef66d7c973c2/lib/generators.nix#L647-L648

Not sure if it should be doing that?
