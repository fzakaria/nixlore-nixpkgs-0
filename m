From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oathkeeper: run upstream test suite
Date: Sun, 28 Jun 2026 16:21:13 +0000
Message-ID: <502030.rc3488173876@nixpkgs.nixlore.dev>
In-Reply-To: <502030.patch.b1a966691db9@nixpkgs.nixlore.dev>
References: <502030@nixpkgs.nixlore.dev> <502030.patch.b1a966691db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502030#discussion_r3488173876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oathkeeper/package.nix b/pkgs/by-name/oa/oathkeeper/package.nix
> @@ -1,49 +1,112 @@
> [...]
> +      - Supporting multiple authentication and authorization strategies
> +      - Working in Zero-Trust network architectures
> +    '';
> +    homepage = "https://github.com/ory/oathkeeper";
> +    changelog = "https://github.com/ory/oathkeeper/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.asl20;
> +    sourceProvenance = [
> +      lib.sourceTypes.fromSource

We do not need to repeat the default
