From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selfci: init at 0-unstable-2026-01-17
Date: Sun, 18 Jan 2026 22:38:23 +0000
Message-ID: <481172.rc2702782175@nixpkgs.nixlore.dev>
In-Reply-To: <481172.rc2702035458@nixpkgs.nixlore.dev>
References: <481172@nixpkgs.nixlore.dev> <481172.rc2702035458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481172#discussion_r2702782175
X-GitHub-Login: doronbehar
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

Are there any plans to add to Nixpkgs a `fetchRadicle` function that will actually use this protocol directly to download sources?
