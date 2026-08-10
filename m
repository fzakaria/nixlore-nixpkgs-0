From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moji: init at 0.7.0
Date: Mon, 10 Aug 2026 11:48:05 +0000
Message-ID: <550663.rc3749177174@nixpkgs.nixlore.dev>
In-Reply-To: <550663.patch.5c66f12191cb@nixpkgs.nixlore.dev>
References: <550663@nixpkgs.nixlore.dev> <550663.patch.5c66f12191cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550663#discussion_r3749177174
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moji/package.nix b/pkgs/by-name/mo/moji/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  excludedPackages = [ "e2e" ];
> +
> +  preCheck = ''
> +    unset subPackages
> +  '';
> +
> +  checkFlags = [
> +    "-skip=^TestConfigCompactLayoutPutsValuesBelowLabels$"

If you could follow the pattern in `pkgs/by-name/st/steampipe/package.nix` (and other go packages) that'd be great
It's easier to read and add to in the future 🙂
