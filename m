From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdisplay: 5.1.1 -> 5.2.1
Date: Wed, 11 Nov 2026 13:02:45 +0000
Message-ID: <586693.r5859135266@nixpkgs.nixlore.dev>
In-Reply-To: <586693@nixpkgs.nixlore.dev>
References: <586693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586693#pullrequestreview-5859135266
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested, works fine
```console
$ nix-build -A betterdisplay --arg config '{ allowUnfree = true; }'
/nix/store/yjcba1jp3arvwpmficn4q5zsdiqrv0wi-betterdisplay-5.2.1
```
https://github.com/user-attachments/assets/21f83f77-3cd2-44dd-b651-230f10cec734

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
