From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacetimedb: 1.11.3 -> 1.12.0
Date: Sat, 21 Feb 2026 19:16:03 +0000
Message-ID: <487408.rc2836490255@nixpkgs.nixlore.dev>
In-Reply-To: <487408.patch.2698f7085251@nixpkgs.nixlore.dev>
References: <487408@nixpkgs.nixlore.dev> <487408.patch.2698f7085251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487408#discussion_r2836490255
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
> @@ -14,20 +15,21 @@
> [...]
> +  version = "1.12.0";
>  
>    src = fetchFromGitHub {
>      owner = "clockworklabs";
>      repo = "spacetimedb";
> -    rev = "02449737ca3b29e7e39679fccbef541a50f32094";
> -    hash = "sha256-3e/uxyvxWsEpKV0ynDZ2rqLNIeuBtiG8EEoawswg+0o=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
