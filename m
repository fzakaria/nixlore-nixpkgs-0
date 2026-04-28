From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scran: init at 0.8.1
Date: Tue, 28 Apr 2026 22:22:20 +0000
Message-ID: <511155.rc3157566450@nixpkgs.nixlore.dev>
In-Reply-To: <511155.patch.aeaa3bf89b9f@nixpkgs.nixlore.dev>
References: <511155@nixpkgs.nixlore.dev> <511155.patch.aeaa3bf89b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511155#discussion_r3157566450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scran/package.nix b/pkgs/by-name/sc/scran/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    wayland-protocols
> +    wayland
> +    blend2d
> +    libxkbcommon
> +    ffmpeg
> +    pipewire
> +    scranSdBusPackage
> +  ];

```suggestion
    (if systemdSupport then systemd else basu)
  ];
```
Please format using the formatter
