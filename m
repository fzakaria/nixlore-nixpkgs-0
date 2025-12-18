From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchutils: 0.4.2 -> 0.4.4 (#446436)
Date: Thu, 18 Dec 2025 12:09:38 +0000
Message-ID: <446670.c3669980233@nixpkgs.nixlore.dev>
In-Reply-To: <446670@nixpkgs.nixlore.dev>
References: <446670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446670#issuecomment-3669980233
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to download for me:
```console
patchutils-0.4.4.tar.xz> trying http://cyberelk.net/tim/data/patchutils/stable/patchutils-0.4.4.tar.xz
patchutils-0.4.4.tar.xz>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
patchutils-0.4.4.tar.xz>                                  Dload  Upload   Total   Spent    Left  Speed
patchutils-0.4.4.tar.xz> 100   279 100   279   0     0  1373     0  --:--:-- --:--:-- --:--:--  1374
patchutils-0.4.4.tar.xz>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
patchutils-0.4.4.tar.xz> curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
```

This should fix https://github.com/NixOS/nixpkgs/issues/446436 and https://github.com/NixOS/nixpkgs/issues/32084.

I prepared a branch where we can rebuild all patches to test if their hash has changed by this update: https://github.com/gepbird/nixpkgs/commits/test/446670/.
