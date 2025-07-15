From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-rss-plugin-markasread: init at 2022-07-05
Date: Tue, 15 Jul 2025 06:58:59 +0000
Message-ID: <425189.rc2206579476@nixpkgs.nixlore.dev>
In-Reply-To: <425189.patch.354a649b1d46@nixpkgs.nixlore.dev>
References: <425189@nixpkgs.nixlore.dev> <425189.patch.354a649b1d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425189#discussion_r2206579476
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix b/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    longDescription = ''
> +      This plugin for Tiny Tiny RSS (tt-rss) adds a checkbox in the article
> +      footer to mark an article as read and unread just like in discontinued
> +      Google Reader.
> +    '';
> +    license = licenses.free; # No explicit license found in repository
> +    homepage = "https://github.com/Elv1zz/ttrss_plugin-markasread";
> +    maintainers = with maintainers; [ lostmsu ];

```suggestion
    maintainers = with lib.maintainers; [ lostmsu ];
```
