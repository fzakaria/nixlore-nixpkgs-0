From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: 3.115 -> 3.115.1
Date: Mon, 01 Sep 2025 14:52:06 +0000
Message-ID: <439063.c3242646985@nixpkgs.nixlore.dev>
In-Reply-To: <439063@nixpkgs.nixlore.dev>
References: <439063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439063#issuecomment-3242646985
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no relevant change in this release, which is why I didn't bump cacert.
```shell
$ diff -r /nix/store/4h13hlck4azq0hs6d0nnbn9kyapxvnx4-nss-cacert-3.115  /nix/store/xv5g8y6ba038mcv16vyha7k37fvq34ib-nss-cacert-3.115.1
diff '--color=auto' -r /nix/store/4h13hlck4azq0hs6d0nnbn9kyapxvnx4-nss-cacert-3.115/nix-support/setup-hook /nix/store/xv5g8y6ba038mcv16vyha7k37fvq34ib-nss-cacert-3.115.1/nix-support/setup-hook
1c1
< export NIX_SSL_CERT_FILE="${NIX_SSL_CERT_FILE:-/nix/store/4h13hlck4azq0hs6d0nnbn9kyapxvnx4-nss-cacert-3.115/etc/ssl/certs/ca-bundle.crt}"
---
> export NIX_SSL_CERT_FILE="${NIX_SSL_CERT_FILE:-/nix/store/xv5g8y6ba038mcv16vyha7k37fvq34ib-nss-cacert-3.115.1/etc/ssl/certs/ca-bundle.crt}"
6c6
<   export NIX_SSL_CERT_FILE="/nix/store/4h13hlck4azq0hs6d0nnbn9kyapxvnx4-nss-cacert-3.115/etc/ssl/certs/ca-bundle.crt"
---
>   export NIX_SSL_CERT_FILE="/nix/store/xv5g8y6ba038mcv16vyha7k37fvq34ib-nss-cacert-3.115.1/etc/ssl/certs/ca-bundle.crt"
