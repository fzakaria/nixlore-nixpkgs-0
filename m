From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nebula: 1.10.3 -> 1.11.1
Date: Thu, 01 Oct 2026 06:15:31 +0000
Message-ID: <556602.rc4152392450@nixpkgs.nixlore.dev>
In-Reply-To: <556602.patch.6425f9a75153@nixpkgs.nixlore.dev>
References: <556602@nixpkgs.nixlore.dev> <556602.patch.6425f9a75153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556602#discussion_r4152392450
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nebula/package.nix b/pkgs/by-name/ne/nebula/package.nix
> @@ -8,16 +8,16 @@
> [...]
>      repo = "nebula";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-sF/NZpBxbJWHTjx6Nuv7WHgUqhYbBq2/g7nB3wxNDHg=";
> +    hash = "sha256-3YxOq9kxNShkIbFZ6P9kCkNl8nraICMlp2jSCBnlSP4=";
>    };
>  
> -  vendorHash = "sha256-zzYywNbeccW4Ujig20oBUZsJBQFvCIkCNOuBMxGxaqE=";
> +  vendorHash = "sha256-I0pV4nosm1j7FqGmgkQWe24umRzBnMb2gvEiZr0uTFo=";

```suggestion
  version = "1.11.2";

  src = fetchFromGitHub {
    owner = "slackhq";
    repo = "nebula";
    tag = "v${finalAttrs.version}";
    hash = "sha256-jzXfKPefw+V2RQBUuxXWoKj1CsVrB4GHdzZJD0zZ0g8=";
  };

  vendorHash = "sha256-5+DTf3muD82UKZ+toBh1Ypz/5pvIVZIaqA5j3DBhppU=";
```

Based on #568043, didn't build it yet.

Not sure if the suggestion would apply cleanly (it looks weird on my end) but basically this PR should be bumped to 1.11.2 😅
