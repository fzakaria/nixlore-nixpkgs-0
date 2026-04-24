From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extism-js: build from source
Date: Fri, 24 Apr 2026 12:01:27 +0000
Message-ID: <500048.rc3137528870@nixpkgs.nixlore.dev>
In-Reply-To: <500048.rc3121217903@nixpkgs.nixlore.dev>
References: <500048@nixpkgs.nixlore.dev> <500048.rc3121217903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500048#discussion_r3137528870
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js-core/package.nix b/pkgs/by-name/ex/extism-js-core/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    description = "Write Extism plugins in JavaScript & TypeScript";
> +    homepage = "https://github.com/extism/js-pdk";
> +    license = lib.licenses.bsd3;
> +    mainProgram = "extism-js";
> +    maintainers = [
> +      lib.maintainers.diogotcorreia
> +      lib.maintainers.dotlambda
> +    ];

You're right, it doesn't, was copied from extism-js
