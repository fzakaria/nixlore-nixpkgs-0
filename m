From: "derjohn" <derjohn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jameica: Migration Issues with plugin "hibiscus" from 2.10 to 2.12
Date: Tue, 23 Dec 2025 13:22:54 +0000
Message-ID: <469580.c3686624889@nixpkgs.nixlore.dev>
In-Reply-To: <469580@nixpkgs.nixlore.dev>
References: <469580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469580#issuecomment-3686624889
X-GitHub-Login: derjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eylem451 You can use old derivations of nix packages on a current system with "trick" like this:

```
nix-shell -p '(import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/refs/tags/22.05.tar.gz") {}).jameica'
```
