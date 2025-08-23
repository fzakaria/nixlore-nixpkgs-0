From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Sat, 23 Aug 2025 07:33:21 +0000
Message-ID: <432251.c3216535863@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3216535863
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe grep through /etc/tmpfiles.d to see which rule files try to touch /var/run?
```
# grep '/var/run' -R /etc/tmpfiles.d/
/etc/tmpfiles.d/var.conf:L /var/run - - - - ../run
```
