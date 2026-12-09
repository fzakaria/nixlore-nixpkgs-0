From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mornye: init at 5.3.1
Date: Wed, 09 Dec 2026 16:51:11 +0000
Message-ID: <589649.rc4860254368@nixpkgs.nixlore.dev>
In-Reply-To: <589649.patch.a684132f58f4@nixpkgs.nixlore.dev>
References: <589649@nixpkgs.nixlore.dev> <589649.patch.a684132f58f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589649#discussion_r4860254368
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mornye/update.sh b/pkgs/by-name/mo/mornye/update.sh

```suggestion
  hash=$(nix --extra-experimental-features "nix-command flakes" \
```
this may not work without flakes enabled as well, so just to be safe :)
