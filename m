From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Wed, 02 Sep 2026 16:40:25 +0000
Message-ID: <557438.rc3916420454@nixpkgs.nixlore.dev>
In-Reply-To: <557438.rc3916159384@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.rc3916159384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r3916420454
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +        version
> +        src
> +        sourceRoot
> +        ;
> +      pnpm = pnpm_11;
> +      fetcherVersion = 4;
> +      hash = "sha256-eMpoFe+TfD1MVQM4JrXrfgc4MNjkeDT3GAVXJ8sbp/A=";
> +    };

Seems like doing it that way we lose some easy overrideability like with src and the pname, since we'd need to override the src for both the webui and the normal package, or am I mistaken?
