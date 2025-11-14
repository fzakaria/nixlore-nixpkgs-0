From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: add fetchGitHashesScript
Date: Fri, 14 Nov 2025 08:41:06 +0000
Message-ID: <461421.rc2526488492@nixpkgs.nixlore.dev>
In-Reply-To: <461421.rc2525626156@nixpkgs.nixlore.dev>
References: <461421@nixpkgs.nixlore.dev> <461421.rc2525626156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461421#discussion_r2526488492
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/butterfly/package.nix b/pkgs/by-name/bu/butterfly/package.nix
> @@ -49,8 +50,14 @@ flutter335.buildFlutterApplication {
> [...]
> +          dart.fetchGitHashesScript
> +          "--input"
> +          ./pubspec.lock.json
> +          "--output"
> +          ./git-hashes.json
> +        ];
> +        supportedFeatures = [ ];
>        }

Updater has access to the tree so it doesn't have to
