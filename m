From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpewebkit: init at 2.50.6
Date: Thu, 19 Mar 2026 16:09:09 +0000
Message-ID: <495988.rc2961124816@nixpkgs.nixlore.dev>
In-Reply-To: <495988.r3976231299@nixpkgs.nixlore.dev>
References: <495988@nixpkgs.nixlore.dev> <495988.r3976231299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495988#discussion_r2961124816
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpewebkit/package.nix b/pkgs/by-name/wp/wpewebkit/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    "-DPORT=WPE"
> +  ];
> +
> +  meta = {
> +    description = ''
> +      An Open Source Web engine for Linux-based embedded devices designed with flexibility and hardware acceleration in mind,
> +      leveraging common 3D graphics APIs for best performance.
> +    '';

`meta.description` should be:
- short, just one sentence.
- Not start with the definite or an indefinite article.
- Not end with a period (or any punctuation for that matter).

```suggestion
    description = "Web engine for Linux embedded devices with hardware acceleration";
    longDescription = ''
      An Open Source Web engine for Linux-based embedded devices designed with flexibility and hardware acceleration in mind,
      leveraging common 3D graphics APIs for best performance.
    '';
```
