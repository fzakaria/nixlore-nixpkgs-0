From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Sun, 08 Mar 2026 00:43:07 +0000
Message-ID: <497402.rc2900902811@nixpkgs.nixlore.dev>
In-Reply-To: <497402.patch.b077f0d1170e@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev> <497402.patch.b077f0d1170e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#discussion_r2900902811
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.editorconfig b/.editorconfig
> @@ -79,7 +79,7 @@ indent_size = unset
>  trim_trailing_whitespace = true
>  
>  # binaries
> -[*.nib]
> +[*.{nib,torrent}]

Otherwise `nix fmt` thinks torrent files are text files and complains about the lack of a trailing newline.
