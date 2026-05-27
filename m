From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openvino-genai: init at 2026.2.0.0
Date: Wed, 27 May 2026 17:08:06 +0000
Message-ID: <524922.rc3312500715@nixpkgs.nixlore.dev>
In-Reply-To: <524922.patch.340a0a7ed62a@nixpkgs.nixlore.dev>
References: <524922@nixpkgs.nixlore.dev> <524922.patch.340a0a7ed62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524922#discussion_r3312500715
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino-tokenizers/package.nix b/pkgs/by-name/op/openvino-tokenizers/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "OpenVINO Tokenizers - text tokenisation extensions for OpenVINO";
> +    homepage = "https://github.com/openvinotoolkit/openvino_tokenizers";
> +    changelog = "https://github.com/openvinotoolkit/openvino_tokenizers/releases/tag/${finalAttrs.version}";

src tag, not version.
