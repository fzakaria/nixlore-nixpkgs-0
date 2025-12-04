From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP: libxml is acting differently from upstream since PHP 8.4.14
Date: Thu, 04 Dec 2025 17:58:56 +0000
Message-ID: <467537.c3613593998@nixpkgs.nixlore.dev>
In-Reply-To: <467537@nixpkgs.nixlore.dev>
References: <467537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467537#issuecomment-3613593998
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need machine, you can use docker to reproduce that like showed in og post, anyways here you go
```
> podman run docker.io/library/php:8.4.15-cli -i | grep libxml
libxml Version => 2.9.14
libxml
libxml2 Version => 2.9.14
```
