From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-server: 6.15.0 -> 6.17.0
Date: Tue, 17 Feb 2026 21:16:54 +0000
Message-ID: <469865.rc2819127488@nixpkgs.nixlore.dev>
In-Reply-To: <469865.rc2818946350@nixpkgs.nixlore.dev>
References: <469865@nixpkgs.nixlore.dev> <469865.rc2818946350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469865#discussion_r2819127488
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
> @@ -33,7 +34,7 @@
>  
>  buildPythonApplication rec {

Please read my message more carefully, I added these things. I got the error. Then, for debugging, I hardcoded values instead of actually using `finalAttrs` but still leaving it in as function argument. Still got the error.

Edit:
The solution here was that I had branched off from an old commit of nixpkgs.
