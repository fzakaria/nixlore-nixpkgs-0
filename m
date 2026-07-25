From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badness: init at 0.16.0
Date: Sat, 25 Jul 2026 18:50:53 +0000
Message-ID: <545385.rc3650813366@nixpkgs.nixlore.dev>
In-Reply-To: <545385.rc3649573771@nixpkgs.nixlore.dev>
References: <545385@nixpkgs.nixlore.dev> <545385.rc3649573771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545385#discussion_r3650813366
X-GitHub-Login: jolars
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

Thanks!
