From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: do not skip packages with excluded transitive imports
Date: Sun, 25 Oct 2026 14:17:01 +0000
Message-ID: <578530.rc4371140579@nixpkgs.nixlore.dev>
In-Reply-To: <578530.r5643622808@nixpkgs.nixlore.dev>
References: <578530@nixpkgs.nixlore.dev> <578530.r5643622808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578530#discussion_r4371140579
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httptap/package.nix b/pkgs/by-name/ht/httptap/package.nix
> @@ -32,5 +32,6 @@ buildGoModule (finalAttrs: {
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ jpetrucciani ];
>      mainProgram = "httptap";
> +    platforms = lib.platforms.linux;

Again, move the commit message explanation to here.
