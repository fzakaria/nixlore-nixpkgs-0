From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Tue, 06 Oct 2026 12:41:48 +0000
Message-ID: <516038.rc4195365091@nixpkgs.nixlore.dev>
In-Reply-To: <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev> <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#discussion_r4195365091
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retrom/package.nix b/pkgs/by-name/re/retrom/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  faketty,
> +  perl,
> +  protobuf_29,
> +  webkitgtk_4_1,
> +  openssl,
> +  glib-networking,
> +  gst_all_1,
> +  postgresql,

I would pin this to a specific version. If I am not mistaken, upstream retrom pins postgres 17, so maybe add `postgresql_17`?
I am not sure how nix services handle psql version migrations, which can be a headache... It would be cool if the upstream version would support something lightweight like sqlite.
