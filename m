From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostunnel: 1.8.4 -> 1.10.0
Date: Wed, 17 Jun 2026 18:55:05 +0000
Message-ID: <528177.c4734149114@nixpkgs.nixlore.dev>
In-Reply-To: <528177@nixpkgs.nixlore.dev>
References: <528177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528177#issuecomment-4734149114
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a regression, but --version outputs master instead of a real version number:
```
ghostunnel --version
rev master built with go1.26.3 (pkcs11: true, keychain: false)
```
