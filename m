From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materia-theme: reinit without gtk-engine-murrine
Date: Mon, 31 Aug 2026 17:20:11 +0000
Message-ID: <556957.rc3896741875@nixpkgs.nixlore.dev>
In-Reply-To: <556957.patch.5247b1951755@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev> <556957.patch.5247b1951755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957#discussion_r3896741875
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17780,6 +17743,17 @@
> [...]
> +    githubId = 29308361;
> +    name = "May";
> +    keys = [
> +      {
> +        fingerprint = "2908 6DCF 6374 6968 DACA  8B8F 8B5F F186 D06F 16B9";
> +      }
> +    ];
> +  };

Sorry to keep forcing you to make changes, but adding yourself to the maintainers list should be a separate commit from adding the packages (and each package addition should also be its own commit, sorry for missing that earlier)
