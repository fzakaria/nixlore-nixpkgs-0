From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selfci: init at 0-unstable-2026-01-17
Date: Sun, 18 Jan 2026 02:56:09 +0000
Message-ID: <481172.rc2702035458@nixpkgs.nixlore.dev>
In-Reply-To: <481172.patch.971ad07fe763@nixpkgs.nixlore.dev>
References: <481172@nixpkgs.nixlore.dev> <481172.patch.971ad07fe763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481172#discussion_r2702035458
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/selfci/package.nix b/pkgs/by-name/se/selfci/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "selfci";
> +  version = "0-unstable-2026-01-17";
> +
> +  src = fetchgit {
> +    url = "https://radicle.dpc.pw/z2tDzYbAXxTQEKTGFVwiJPajkbeDU.git";

How important realistically this host becomes? It's a $5 Hetzner VPS, but if it ever has issues, I will not be breaking NixOS, right? :D
