From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webeep-sync: init at 1.0.3-unstable-2024-04-30
Date: Wed, 01 Apr 2026 12:40:29 +0000
Message-ID: <501366.rc3021842944@nixpkgs.nixlore.dev>
In-Reply-To: <501366.rc3020579637@nixpkgs.nixlore.dev>
References: <501366@nixpkgs.nixlore.dev> <501366.rc3020579637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501366#discussion_r3021842944
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webeep-sync/package.nix b/pkgs/by-name/we/webeep-sync/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  nativeBuildInputs = [
> +    pnpmConfigHook
> +    pnpm_10
> +    writableTmpDirAsHomeHook
> +    makeWrapper
> +    nodejs
> +    zip
> +    git

No worries, I enjoyed our work together
