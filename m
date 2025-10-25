From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltspice: init at 24.1.10
Date: Sat, 25 Oct 2025 09:03:13 +0000
Message-ID: <453532.rc2462678969@nixpkgs.nixlore.dev>
In-Reply-To: <453532.patch.7942113f43d0@nixpkgs.nixlore.dev>
References: <453532@nixpkgs.nixlore.dev> <453532.patch.7942113f43d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453532#discussion_r2462678969
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltspice/package.nix b/pkgs/by-name/lt/ltspice/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +        "application/jft"
> +        "application/mos"
> +      ];
> +    })
> +  ];
> +
> +  meta = {
> +    description = "SPICE simulator, schematic capture and waveform viewer.";

```suggestion
    description = "SPICE simulator, schematic capture and waveform viewer";
```
