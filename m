From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-bios-fan-control: init package and module
Date: Fri, 05 Sep 2025 05:44:39 +0000
Message-ID: <439978.rc2324156333@nixpkgs.nixlore.dev>
In-Reply-To: <439978.patch.b08382f30da3@nixpkgs.nixlore.dev>
References: <439978@nixpkgs.nixlore.dev> <439978.patch.b08382f30da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439978#discussion_r2324156333
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dell-bios-fan-control/package.nix b/pkgs/by-name/de/dell-bios-fan-control/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    description = "Simple tool to enable or disable the SMBIOS (auto) fan control on various Dell laptops";
> +    homepage = "https://github.com/TomFreudenberg/dell-bios-fan-control";
> +    license = lib.licenses.gpl2Plus;
> +    mainProgram = "dell-bios-fan-control";
> +    maintainers = with lib.maintainers; [ rickyelopez ];
> +    platforms = [ "x86_64-linux" ];
> +  };
> +})

```suggestion
}
```
