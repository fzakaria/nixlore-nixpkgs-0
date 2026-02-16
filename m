From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Mon, 16 Feb 2026 19:41:25 +0000
Message-ID: <491124.rc2813826422@nixpkgs.nixlore.dev>
In-Reply-To: <491124.rc2813823191@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev> <491124.rc2813823191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#discussion_r2813826422
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    description =
> +      "Voice-to-text with push-to-talk for Wayland compositors"
> +      + lib.optionalString vulkanEnabled ", using Vulkan for generic GPU acceleration";
> +    homepage = "https://voxtype.io";
> +    downloadPage = "https://voxtype.io/download/";
> +    changelog = "https://github.com/peteonrails/voxtype/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ DuskyElf ];

wrong judgement, "DuskyElf" is in the maintainers list
