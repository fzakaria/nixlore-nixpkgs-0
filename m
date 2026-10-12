From: "ConcurAc" <ConcurAc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Mon, 12 Oct 2026 04:50:50 +0000
Message-ID: <516038.rc4244764907@nixpkgs.nixlore.dev>
In-Reply-To: <516038.rc4195365091@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev> <516038.rc4195365091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#discussion_r4244764907
X-GitHub-Login: ConcurAc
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

Good insight, I'll switch it back to 17 and keep this in-mind so I know where to reference upstream
