From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl, curlFull, curlWithGnuTls: move to pkgs/by-name; curlFull: include c-ares support
Date: Mon, 10 Aug 2026 11:15:56 +0000
Message-ID: <550289.c5239400687@nixpkgs.nixlore.dev>
In-Reply-To: <550289@nixpkgs.nixlore.dev>
References: <550289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550289#issuecomment-5239400687
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pname` _"must not contain uppercase letters"_;

But `curlFull.pname == `curl.pname`.

>  and there are more `*-full` and `*Full` packages in `all-packages.nix`:

You should compare the amount of `Full` directories in `pkgs/by-name/*/*` and verify per each that the `*Full` is overriding a non `Full` package.
