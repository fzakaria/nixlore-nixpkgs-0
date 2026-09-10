From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Thu, 10 Sep 2026 16:45:38 +0000
Message-ID: <553381.rc3981432335@nixpkgs.nixlore.dev>
In-Reply-To: <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev> <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#discussion_r3981432335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +      Crew only detects it; it never installs or authenticates on your behalf.
> +      Set KIROCREW_KIRO_BIN to point at a specific binary.
> +    '';
> +    homepage = "https://kiro.dev/crew/";
> +    changelog = "https://github.com/kirodotdev/KiroCrew/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.asl20;
> +    # The source tree ships prebuilt native libraries for the vendored
> +    # llama-cpp-python runtime (src/kiro_crew/_vendor/llama_cpp_libs/*).

Not a fan of this, but maybe something we can fix later
