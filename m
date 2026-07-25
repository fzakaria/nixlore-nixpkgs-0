From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badness: init at 0.16.0
Date: Sat, 25 Jul 2026 05:46:48 +0000
Message-ID: <545385.rc3649573771@nixpkgs.nixlore.dev>
In-Reply-To: <545385.patch.1ef2538d9c6b@nixpkgs.nixlore.dev>
References: <545385@nixpkgs.nixlore.dev> <545385.patch.1ef2538d9c6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545385#discussion_r3649573771
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/badness/package.nix b/pkgs/by-name/ba/badness/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-BuDBIscfRnoMp8hqy3TSs/2/TLhVXn669eBNMPmxLZc=";
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +

```suggestion
doInstallCheck = true;
```
i think you need this for the version check
