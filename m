From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-kernels: expose kernel manual pages (linux-manual) in packagesFor
Date: Fri, 13 Feb 2026 10:37:19 +0000
Message-ID: <490073.c3896451357@nixpkgs.nixlore.dev>
In-Reply-To: <490073@nixpkgs.nixlore.dev>
References: <490073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490073#issuecomment-3896451357
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current solution I am using (but I dislike)

```nix
    (pkgs.linux-manual.override {
      linuxPackages_latest = config.boot.kernelPackages;
    })
```
