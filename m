From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fonts/gdouros: fix dead source
Date: Sat, 28 Nov 2026 20:13:07 +0000
Message-ID: <593521.rc4728638692@nixpkgs.nixlore.dev>
In-Reply-To: <593521.rc4728608765@nixpkgs.nixlore.dev>
References: <593521@nixpkgs.nixlore.dev> <593521.rc4728608765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593521#discussion_r4728638692
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/gdouros/default.nix b/pkgs/data/fonts/gdouros/default.nix
> @@ -1,100 +1,81 @@
> [...]
>          inherit description;
> -        # see https://web.archive.org/web/20221006174450/https://dn-works.com/wp-content/uploads/2020/UFAS-Docs/License.pdf
> -        # quite draconian: non-commercial, no modifications,
> -        # no redistribution, "a single instantiation and no
> -        # network installation"
> -        license = lib.licenses.unfree;
> +        # see https://metadata.ftp-master.debian.org/changelogs//main/t/ttf-ancient-fonts/ttf-ancient-fonts_2.60-5_copyright
> +        license = lib.licenses.free;

(Having the URL in the license definition would be *in addition* to having it in a comment: having it in the license definition is for the purposes of seeing what the license text is, having it in the comment explains why it applies here in particular. The fact that both links are identical is an oddity of this package, but I think not having it in both places would be more confusing.)
