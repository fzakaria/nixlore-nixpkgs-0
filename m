From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openvino-genai: init at 2026.2.0.0
Date: Wed, 27 May 2026 17:05:26 +0000
Message-ID: <524922.rc3312486959@nixpkgs.nixlore.dev>
In-Reply-To: <524922.patch.5bc6eb63e6f5@nixpkgs.nixlore.dev>
References: <524922@nixpkgs.nixlore.dev> <524922.patch.5bc6eb63e6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524922#discussion_r3312486959
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino-genai/package.nix b/pkgs/by-name/op/openvino-genai/package.nix
> @@ -0,0 +1,200 @@
> [...]
> +      the inference backend. It supports continuous batching, speculative decoding,
> +      and a range of text, image, and speech generation pipelines.
> +    '';
> +    homepage = "https://github.com/openvinotoolkit/openvino.genai";
> +    changelog = "https://github.com/openvinotoolkit/openvino.genai/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ ];

Same
