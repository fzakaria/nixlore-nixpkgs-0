From: "kamalmarhubi" <kamalmarhubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] karabiner-elements: fix notarization for drivers, karabiner-dk: init at 6.2.0, kanata: Fix darwin drivers based on karabiner-elements, haskellPackages.kmonad: add output for darwinDriver
Date: Sat, 27 Sep 2025 19:52:05 +0000
Message-ID: <445407.rc2384299530@nixpkgs.nixlore.dev>
In-Reply-To: <445407.patch.4a883e81805c@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev> <445407.patch.4a883e81805c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407#discussion_r2384299530
X-GitHub-Login: kamalmarhubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karabiner-dk/package.nix b/pkgs/by-name/ka/karabiner-dk/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    owner = "pqrs-org";
> +    repo = "Karabiner-DriverKit-VirtualHIDDevice";
> +    tag = "v${finalAttrs.sourceVersion}";
> +    hash = "sha256-Gw40F9gB+9sDg8swiOCfpCbc1gNHR0NbISOEJmpkWz8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    libarchive

```suggestion
    darwin.ditto
```
