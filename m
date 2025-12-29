From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.haishoku: attribute haishoku missing
Date: Mon, 29 Dec 2025 20:16:18 +0000
Message-ID: <475073.c3697411950@nixpkgs.nixlore.dev>
In-Reply-To: <475073@nixpkgs.nixlore.dev>
References: <475073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475073#issuecomment-3697411950
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try using the following command:
```console
nix-shell -p python313Packages.haishoku -I nixpkgs=channel:nixos-25.11
```
