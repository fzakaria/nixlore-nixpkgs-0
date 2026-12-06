From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-avahi-cname: 2.7.0 -> 3.0.0
Date: Sun, 06 Dec 2026 23:44:02 +0000
Message-ID: <598264.r6213865631@nixpkgs.nixlore.dev>
In-Reply-To: <598264@nixpkgs.nixlore.dev>
References: <598264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598264#pullrequestreview-6213865631
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Built on `x86_64-linux` and tested locally; it works as expected.
- Tested for reproducibility following the guidance at https://reproducible.nixos.org/; it is reproducible.
- Removal of the `ldflags` for the `commit` and `date` is okay as the embedment of those values was removed in https://github.com/grishy/go-avahi-cname/commit/bbb48df85cf19dc37af21f2625d626f933284f9b.

Reviewed-by: magicquark <magicquark@users.noreply.github.com>
