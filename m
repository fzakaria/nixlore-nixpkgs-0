From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openshot-qt: depends on (insecure) "qtwebengine-5.15.19", inhibits upgrade to 25.11
Date: Sun, 30 Nov 2025 22:50:05 +0000
Message-ID: <466670.c3593731110@nixpkgs.nixlore.dev>
In-Reply-To: <466670@nixpkgs.nixlore.dev>
References: <466670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466670#issuecomment-3593731110
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Its not mentioned that openshot is the problem

Yeah that's already covered in https://github.com/NixOS/nixpkgs/issues/209804. My current workaround is

```sh
nixos-rebuild build --show-trace |& grep 'while evaluating derivation'
```
