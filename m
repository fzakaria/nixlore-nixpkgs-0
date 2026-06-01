From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avm: init at 1.0.0
Date: Mon, 01 Jun 2026 14:26:57 +0000
Message-ID: <526548.rc3334881511@nixpkgs.nixlore.dev>
In-Reply-To: <526548.rc3333299412@nixpkgs.nixlore.dev>
References: <526548@nixpkgs.nixlore.dev> <526548.rc3333299412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526548#discussion_r3334881511
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avm/package.nix b/pkgs/by-name/av/avm/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    rev-prefix = "v";
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/AOMediaCodec/avm";
> +    description = "AVM (AOM Video Model) is the reference software for AV2 codec from Alliance for Open Media";
> +    changelog = "https://github.com/AOMediaCodec/avm/blob/v${finalAttrs.version}/CHANGELOG";
> +    license = lib.licenses.bsd3Clear;

added myself as a maintainer
