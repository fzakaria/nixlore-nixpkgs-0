From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-osk: init at 1.9.0
Date: Sun, 27 Sep 2026 11:37:36 +0000
Message-ID: <567401.rc4115183071@nixpkgs.nixlore.dev>
In-Reply-To: <567401.patch.1ed03de8ecfa@nixpkgs.nixlore.dev>
References: <567401@nixpkgs.nixlore.dev> <567401.patch.1ed03de8ecfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567401#discussion_r4115183071
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-osk/package.nix b/pkgs/by-name/co/cosmic-osk/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    ];
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/pop-os/cosmic-osk";
> +    description = "On screen keyboard for the COSMIC Desktop Environment";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "cosmic-files";

```suggestion
    mainProgram = "cosmic-osk";
```
