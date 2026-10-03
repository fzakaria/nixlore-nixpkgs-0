From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:17:28 +0000
Message-ID: <564752.rc4175094872@nixpkgs.nixlore.dev>
In-Reply-To: <564752@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175094872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/libtelio/default.nix b/pkgs/by-name/no/nordvpn/libtelio/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "NordSecurity";
> +    repo = "libtelio";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-mnGVkTfpHiig+FnXQivIP+d0AYWZ6z2wu6XcQHP0p1E=";
> +    # pulls in 3rd-party/rust_build_utils, referenced from build.rs
> +    fetchSubmodules = true;

```suggestion
    tag = "v${finalAttrs.version}";
    hash = "sha256-mnGVkTfpHiig+FnXQivIP+d0AYWZ6z2wu6XcQHP0p1E=";
    # pulls in 3rd-party/rust_build_utils, referenced from build.rs
    fetchSubmodules = true;
```
