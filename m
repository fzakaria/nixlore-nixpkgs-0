From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisp: init at 1.6.1
Date: Thu, 08 Oct 2026 19:40:25 +0000
Message-ID: <542081.rc4223381733@nixpkgs.nixlore.dev>
In-Reply-To: <542081.patch.72e309d088b4@nixpkgs.nixlore.dev>
References: <542081@nixpkgs.nixlore.dev> <542081.patch.72e309d088b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542081#discussion_r4223381733
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisp/package.nix b/pkgs/by-name/wh/whisp/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-OzD8Htha/BhOGiTgq42ZEIUZIywy4VK61zqiaBPaFbc=";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config

```suggestion
```

I don't think that's used anywhere. Correct me if I'm wrong.
