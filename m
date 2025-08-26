From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-maven-package: unable to find valid certification path
Date: Tue, 26 Aug 2025 07:14:23 +0000
Message-ID: <435467.c3222922475@nixpkgs.nixlore.dev>
In-Reply-To: <435467@nixpkgs.nixlore.dev>
References: <435467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435467#issuecomment-3222922475
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also happens to me with a Nix in 25.05 and also Lix on unstable. Without docker. Another note: on a nix-darwin system, the variable is set

```
λ echo $NIX_SSL_CERT_FILE
/etc/ssl/certs/ca-certificates.crt
```

(https://github.com/nix-darwin/nix-darwin/blob/master/modules/services/nix-daemon.nix#L63)
