From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate-ff: drop
Date: Sun, 02 Nov 2025 23:25:12 +0000
Message-ID: <457684.rc2485083486@nixpkgs.nixlore.dev>
In-Reply-To: <457684.rc2484177881@nixpkgs.nixlore.dev>
References: <457684@nixpkgs.nixlore.dev> <457684.rc2484177881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457684#discussion_r2485083486
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curl-impersonate/package.nix b/pkgs/by-name/cu/curl-impersonate/package.nix
> @@ -10,12 +10,10 @@ symlinkJoin rec {
>    name = "${pname}-${version}";
>  
>    paths = [
> -    passthru.curl-impersonate-ff
>      passthru.curl-impersonate-chrome
>    ];

Done! I apologize for not looking more closely at this when I opened the PR.
