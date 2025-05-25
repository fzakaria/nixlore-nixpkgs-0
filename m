From: "ivandimitrov8080" <ivandimitrov8080@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Sun, 25 May 2025 16:39:52 +0000
Message-ID: <306159.rc2106250185@nixpkgs.nixlore.dev>
In-Reply-To: <306159.rc1575943481@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev> <306159.rc1575943481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#discussion_r2106250185
X-GitHub-Login: ivandimitrov8080
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +      runHook postInstall
> +    '';
> +
> +    cargoHash = "sha256-d/61hdyooYuqfOSTUcxVUJVhG98uexgPk7h6N1ptIgQ=";
> +
> +    buildInputs = [
> +      systemd
> +      libgcc

I think what he meant here is that libgcc goes into the runtime deps instead of the build deps for this derivation @lolbinarycat
