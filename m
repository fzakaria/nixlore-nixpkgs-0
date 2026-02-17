From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-server: 6.15.0 -> 6.17.0
Date: Tue, 17 Feb 2026 21:15:41 +0000
Message-ID: <469865.rc2819122199@nixpkgs.nixlore.dev>
In-Reply-To: <469865.rc2818946350@nixpkgs.nixlore.dev>
References: <469865@nixpkgs.nixlore.dev> <469865.rc2818946350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469865#discussion_r2819122199
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
> @@ -33,7 +34,7 @@
>  
>  buildPythonApplication rec {

> Also your linked thread seems to recommend not to nitpick one over the other and doesn't seem to make a definite recommendation. How do you want me to proceed?

People fight over this a lot. But through community discussion the finalAttrs pattern is just better, so when you can you should just use it.
