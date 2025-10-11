From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-system-tools: init at 1.4.0
Date: Sat, 11 Oct 2025 03:00:25 +0000
Message-ID: <444748.rc2422432467@nixpkgs.nixlore.dev>
In-Reply-To: <444748.rc2422427534@nixpkgs.nixlore.dev>
References: <444748@nixpkgs.nixlore.dev> <444748.rc2422427534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444748#discussion_r2422432467
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-system-tools/package.nix b/pkgs/by-name/tt/tt-system-tools/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -Dm755 tt-oops/tt-oops.sh $out/bin/tt-oops
> +    wrapProgram "$out/bin/tt-oops" \
> +      --prefix PATH : ${
> +        lib.makeBinPath [

```
[WARN] Failed to collect network statistics
[WARN] ethtool or ip command not available, skipping ethtool information collection
[WARN] dmidecode not available or not running as root, skipping DMI information
```
Might be fine without it?
