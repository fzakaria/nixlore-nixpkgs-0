From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gum: fix reproducibility
Date: Thu, 10 Dec 2026 11:45:25 +0000
Message-ID: <600241.c7584875258@nixpkgs.nixlore.dev>
In-Reply-To: <600241@nixpkgs.nixlore.dev>
References: <600241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600241#issuecomment-7584875258
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ nix-build -A gum
> ...
> /nix/store/vs497j9zb9zv4i4dsx2cnylmyfayza3k-gum-2.0.2
> $ nix-build -A gum --check
> ...
> /nix/store/vs497j9zb9zv4i4dsx2cnylmyfayza3k-gum-2.0.2
> ```

The timestamp only included the date, (re-)building twice in a row is not a sufficient test.
