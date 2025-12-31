From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/movim: fails to load the login page
Date: Wed, 31 Dec 2025 03:44:50 +0000
Message-ID: <474157.c3701378253@nixpkgs.nixlore.dev>
In-Reply-To: <474157@nixpkgs.nixlore.dev>
References: <474157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474157#issuecomment-3701378253
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My server is up just fine (H2O, not Nginx)

```console
$ nix-build -A nixosTests.movim
/nix/store/vnsg946qrl60hnvjwfcs4alfbbfkia7q-vm-test-run-movim-ejabberd-h2o
/nix/store/kjg5xbaw7sxrag6dd23glva2iqkwcxii-vm-test-run-movim-prosody-nginx
```

Tests are running too which do basically on the login flow (tho thru cURL so no static asset checking).
