From: "derjohn" <derjohn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphonePackages.linphone-desktop: build failure on linux-x86_64
Date: Mon, 22 Dec 2025 09:39:54 +0000
Message-ID: <470112.c3681247632@nixpkgs.nixlore.dev>
In-Reply-To: <470112@nixpkgs.nixlore.dev>
References: <470112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470112#issuecomment-3681247632
X-GitHub-Login: derjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who urgently need linphone: Use the old version for the time being:

```
nix-shell -p '(import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/refs/tags/22.05.tar.gz") {}).linphone'
```
