From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orangefs: migrate to by-name
Date: Mon, 04 Aug 2025 16:48:03 +0000
Message-ID: <430961.r3084998587@nixpkgs.nixlore.dev>
In-Reply-To: <430961@nixpkgs.nixlore.dev>
References: <430961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430961#pullrequestreview-3084998587
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

```console
> nix --version
nix (Nix) 2.28.4

> nix --extra-experimental-features nix-command hash convert --hash-algo sha256 0c2yla615j04ygclfavh8g5miqhbml2r0zs2c5mvkacf9in7p7sq
sha256-WJ97bEyOqblrYUJ/kAWtC+JYy0NwK0fZ8wTIEoyiXjA=

> nix --extra-experimental-features nix-command hash convert --hash-algo sha256 0jaq1ffdxgymjciddsy8h8r87nwbif4v5yv4wd7jxysn25a0hdai
sha256-UTUIVBFW+y5P42T7somLi9uDMoLI69Yik9W/3pwLWEk=
```

Reviewed-by: kachick <kachick@users.noreply.github.com>
