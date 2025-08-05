From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dte: init at 1.11.1
Date: Tue, 05 Aug 2025 09:35:04 +0000
Message-ID: <431127.rc2253725932@nixpkgs.nixlore.dev>
In-Reply-To: <431127.patch.ade672d6c77d@nixpkgs.nixlore.dev>
References: <431127@nixpkgs.nixlore.dev> <431127.patch.ade672d6c77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431127#discussion_r2253725932
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dte/package.nix b/pkgs/by-name/dt/dte/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dte";
> +  version = "1.11.1";
> +
> +  src = fetchFromGitLab {

alternatively, `fetchzip { urls = [ … ]; }` could be used with `https://gitlab.com/craigbarnes/dte/-/archive/v1.11.1/dte-v1.11.1.tar.gz` + `https://github.com/craigbarnes/dte/archive/refs/tags/v1.11.1.zip` to cover dte’s mirror in case of an outage. 🤷
