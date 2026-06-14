From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyupdate: drop
Date: Sun, 14 Jun 2026 18:28:21 +0000
Message-ID: <530716.rc3410019605@nixpkgs.nixlore.dev>
In-Reply-To: <530716.rc3408185912@nixpkgs.nixlore.dev>
References: <530716@nixpkgs.nixlore.dev> <530716.rc3408185912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530716#discussion_r3410019605
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -15,6 +15,8 @@
>  - `hurl` has been updated to `8.x.x` which has some breaking changes. See [upstream changelog](https://github.com/Orange-OpenSource/hurl/releases/tag/8.0.0) for details.
>  - `python3Packages.django-health-check` has been updated to major version 4. See its [migration guide](https://codingjoe.dev/django-health-check/migrate-to-v4/) and [changelog](https://github.com/codingjoe/django-health-check/releases/tag/4.0.0) for breaking changes.
>  
> +- `python3Packages.pyupdate` has been removed because it was unused and unmaintained upstream

I agree that it is pretty insignificant, but it's still technically a breaking change.
