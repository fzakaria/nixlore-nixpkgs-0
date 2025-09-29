From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumpyara: init at 1.1.0
Date: Mon, 29 Sep 2025 05:52:42 +0000
Message-ID: <443108.rc2386776743@nixpkgs.nixlore.dev>
In-Reply-To: <443108.r3278019613@nixpkgs.nixlore.dev>
References: <443108@nixpkgs.nixlore.dev> <443108.r3278019613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443108#discussion_r2386776743
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dumpyara-unwrapped/package.nix b/pkgs/by-name/du/dumpyara-unwrapped/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  nix-update-script,
> +  _7zz,
> +  android-tools,
> +  erofs-utils,
> +}:
> +python3Packages.buildPythonApplication {
> +  pname = "dumpyara-unwrapped";
> +  version = "1.0.10-unstable-2025-09-15";

```suggestion
  # unstable because latest release depends on old python libraries which no longer exist in nixpkgs
  version = "1.0.10-unstable-2025-09-15";
```
