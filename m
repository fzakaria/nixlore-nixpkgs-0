From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-rss-plugin-markasread: init at 2022-07-05
Date: Tue, 15 Jul 2025 06:58:45 +0000
Message-ID: <425189.rc2206578873@nixpkgs.nixlore.dev>
In-Reply-To: <425189.patch.354a649b1d46@nixpkgs.nixlore.dev>
References: <425189@nixpkgs.nixlore.dev> <425189.patch.354a649b1d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425189#discussion_r2206578873
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix b/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  meta = with lib; {
> +    description = "Google Reader like 'Mark as read' checkbox for Tiny Tiny RSS";
> +    longDescription = ''
> +      This plugin for Tiny Tiny RSS (tt-rss) adds a checkbox in the article
> +      footer to mark an article as read and unread just like in discontinued
> +      Google Reader.
> +    '';
> +    license = licenses.free; # No explicit license found in repository

```suggestion
    license = lib.licenses.unfree; # No explicit license found in repository
```
That's what the docs suggest
