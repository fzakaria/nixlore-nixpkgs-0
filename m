From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glad: init at 2.0.8
Date: Sun, 07 Jun 2026 15:51:44 +0000
Message-ID: <529172.rc3369632516@nixpkgs.nixlore.dev>
In-Reply-To: <529172.patch.39a6aea8c7f0@nixpkgs.nixlore.dev>
References: <529172@nixpkgs.nixlore.dev> <529172.patch.39a6aea8c7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529172#discussion_r3369632516
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glad/package.nix b/pkgs/by-name/gl/glad/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  meta = {
> +    description = "Multi-Language Vulkan/GL/GLES/EGL/GLX/WGL Loader-Generator based on the official specs";
> +    homepage = "https://gen.glad.sh/";
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];
> +    sourceProvenance = "https://github.com/Dav1dde/glad";

```suggestion
    sourceProvenance = with lib.sourceTypes; [ fromSource ];
```
