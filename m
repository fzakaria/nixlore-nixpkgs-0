From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgrep: 1.2.6 -> 1.2.7
Date: Tue, 10 Nov 2026 11:50:22 +0000
Message-ID: <585042.rc4524490441@nixpkgs.nixlore.dev>
In-Reply-To: <585042.patch.ed49b6fe6b70@nixpkgs.nixlore.dev>
References: <585042@nixpkgs.nixlore.dev> <585042.patch.ed49b6fe6b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585042#discussion_r4524490441
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
> @@ -6,22 +6,27 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-P7d0tx/NhCalOV3Tx+eSVbbCnMbFLigtbbJpA6S5Ypo=";
> +  cargoHash = "sha256-a4evdc/1RRoe1BPPLDKTekSUwfYcNjrlQU7Jf67/Wys=";
> +
> +  nativeBuildInputs = [
> +    sqlite
> +  ];

```suggestion
  ];
  buildInputs = [ sqlite ];
```
