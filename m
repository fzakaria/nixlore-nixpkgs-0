From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb_1011: 10.11.19 -> 10.11.20
Date: Thu, 19 Nov 2026 15:16:23 +0000
Message-ID: <590454.c7013271600@nixpkgs.nixlore.dev>
In-Reply-To: <590454@nixpkgs.nixlore.dev>
References: <590454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590454#issuecomment-7013271600
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all 3 prs dont build

```
mv: cannot stat '/nix/store/4m62yyx0qynnbd70d737qimlsk9smqxw-mariadb-server-10.11.20/lib/mysql/plugin/test_pam_modules/pam_mariadb_mtr.so': No such file or directory
error: build of '/nix/store/i34pvfka5rcgdf1qiwqqy9dg5f0aywmc-mariadb-server-10.11.20.drv' on 'ssh://simon@172.26.1.56' failed: Cannot build '/nix/store/i34pvfka5rcgdf1qiwqqy9dg5f0aywmc-mariadb-server-10.11.20.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4m62yyx0qynnbd70d737qimlsk9smqxw-mariadb-server-10.11.20
         /nix/store/ykyv6iifcgqkcn36rxh6ck1y7d5rkd0z-mariadb-server-10.11.20-man
       Last 25 log lines:
```

same issue as here https://github.com/NixOS/nixpkgs/pull/534850#issuecomment-6973518296
