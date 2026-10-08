From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisp: init at 1.6.1
Date: Thu, 08 Oct 2026 20:28:46 +0000
Message-ID: <542081.rc4223805860@nixpkgs.nixlore.dev>
In-Reply-To: <542081.patch.72e309d088b4@nixpkgs.nixlore.dev>
References: <542081@nixpkgs.nixlore.dev> <542081.patch.72e309d088b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542081#discussion_r4223805860
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisp/package.nix b/pkgs/by-name/wh/whisp/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    glib
> +    gtk4
> +    libadwaita
> +  ];
> +
> +  pythonPath = with python3Packages; [
> +    pygobject3
> +  ];

```suggestion
  dependencies = with python3Packages; [
    pygobject3
  ];
```

`pythonPath` is deprecated.
