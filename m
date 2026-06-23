From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snip: 0.15.0 -> 0.20.0
Date: Tue, 23 Jun 2026 10:59:53 +0000
Message-ID: <534383.rc3459154968@nixpkgs.nixlore.dev>
In-Reply-To: <534383.patch.31dd67110e77@nixpkgs.nixlore.dev>
References: <534383@nixpkgs.nixlore.dev> <534383.patch.31dd67110e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534383#discussion_r3459154968
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snip/package.nix b/pkgs/by-name/sn/snip/package.nix
> @@ -2,21 +2,24 @@
> [...]
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-pRYxTHNdR2NGiE+RdThcmz3zVP5rKVRbt+IEILIgavk=";
> +    hash = "sha256-xX+vyuSNSw1Mfb3NMx2Hk6usQeA1keHT9TEqCRr2GM8=";
>    };
>  
>    vendorHash = "sha256-2MxFZqjNuLzcuu+bsLyOyHIakCxh7j0FUx8LsjZRhrY=";
>  
> +  nativeCheckInputs = [ git ];

```suggestion
  nativeCheckInputs = [ gitMinimal ];
```
