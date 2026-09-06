From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblkio: init at 1.5.0 & use with fio
Date: Sun, 06 Sep 2026 00:12:17 +0000
Message-ID: <558085.r5123530605@nixpkgs.nixlore.dev>
In-Reply-To: <558085@nixpkgs.nixlore.dev>
References: <558085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558085#pullrequestreview-5123530605
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have commit access but this mostly looks good to me. Could you update your commit messages to match the [convention for pkgs][1]? You can also squash the `__structuredAttrs` commit into the initial libblkio commit. It should probably look like this:

* maintainers: add Fumesover
* libblkio: init at 1.5.0
* fio: add support for libblkio

[1]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions
