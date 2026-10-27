From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart_1_0: init at 1.0.0
Date: Tue, 27 Oct 2026 22:05:06 +0000
Message-ID: <579380.rc4394717996@nixpkgs.nixlore.dev>
In-Reply-To: <579380.patch.b526b014c0c7@nixpkgs.nixlore.dev>
References: <579380@nixpkgs.nixlore.dev> <579380.patch.b526b014c0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579380#discussion_r4394717996
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_1_0/package.nix b/pkgs/by-name/st/stalwart_1_0/package.nix
> @@ -0,0 +1,315 @@
> [...]
> +  cacert,
> +  libredirect,
> +  writeTextFile,
> +  withFoundationdb ? false,
> +  stalwartEnterprise ? false,
> +}:
> +let
> +  migrate_v016 =

Also does this still apply?
