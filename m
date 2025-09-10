From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prek: init at 0.1.6
Date: Wed, 10 Sep 2025 20:44:28 +0000
Message-ID: <436754.rc2337852131@nixpkgs.nixlore.dev>
In-Reply-To: <436754.rc2332180346@nixpkgs.nixlore.dev>
References: <436754@nixpkgs.nixlore.dev> <436754.rc2332180346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436754#discussion_r2337852131
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  fetchFromGitHub,
> +  rustPlatform,
> +  git,
> +  python312,
> +  python313,
> +}:
> +
> +rustPlatform.buildRustPackage (rec {

Given that finalAttrs wasn't the issue, could we return to using that, it's considered a better practice than rec.
