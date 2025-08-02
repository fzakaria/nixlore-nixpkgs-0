From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clock-rs: 0.1.215 -> 0.1.216
Date: Sat, 02 Aug 2025 05:52:28 +0000
Message-ID: <430159.rc2249134670@nixpkgs.nixlore.dev>
In-Reply-To: <430159.patch.08c53a27b4b4@nixpkgs.nixlore.dev>
References: <430159@nixpkgs.nixlore.dev> <430159.patch.08c53a27b4b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430159#discussion_r2249134670
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clock-rs/package.nix b/pkgs/by-name/cl/clock-rs/package.nix
> @@ -6,24 +6,24 @@
> [...]
>      repo = "clock-rs";
>      tag = "v${version}";
> -    sha256 = "sha256-uDEvJqaaBNRxohYqHE6qfqUF07ynRvGwJKWbYfgPEvg=";
> +    sha256 = "sha256-sSofMZThR025O2J4PnOMWVEuBt/+oZ01yDAQAijca0A=";
>    };
>  
> -  cargoHash = "sha256-Zry6mkOUdEgC95Y3U3RCXPJUsmaSoRPlHvUThI92GQU=";
> +  cargoHash = "sha256-JwZsvbkErmjeNi/BLu96cO0bzyMCUqCyCFLnHf2cHYc=";

```suggestion
  cargoHash = "sha256-7gpD7aAma9Ye7sxqm1wGekcovXxdd11XOMf7fKWZrcA=";
```

If I use `nix-update-script` for this package, it suggest same `cargoHash` which appeared in https://github.com/NixOS/nixpkgs/pull/430159#pullrequestreview-3080926957
