From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.exllamav2: init at 0.3.2; python3Packages.exllamav3: init at 0.0.20
Date: Mon, 19 Jan 2026 09:25:25 +0000
Message-ID: <481121.rc2703926551@nixpkgs.nixlore.dev>
In-Reply-To: <481121.patch.ffb1019f79c2@nixpkgs.nixlore.dev>
References: <481121@nixpkgs.nixlore.dev> <481121.patch.ffb1019f79c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481121#discussion_r2703926551
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/exllamav2/default.nix b/pkgs/development/python-modules/exllamav2/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/turboderp-org/exllamav2";
> +    description = "Inference library for running LLMs locally on modern consumer-class GPUs";
> +    changelog = "https://github.com/turboderp-org/exllamav2/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    platforms = with lib.platforms; windows ++ linux;
> +    broken = !cudaSupport;

Please, briefly mention the reasoning in a comment.
