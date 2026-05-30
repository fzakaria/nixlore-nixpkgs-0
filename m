From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 2025.924.154138 -> 2026.516.143833
Date: Sat, 30 May 2026 12:31:50 +0000
Message-ID: <521906.c4582821771@nixpkgs.nixlore.dev>
In-Reply-To: <521906@nixpkgs.nixlore.dev>
References: <521906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521906#issuecomment-4582821771
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure we actually need the `srcHash` conditional, my failure was due to
```
┃ error: build of '/nix/store/fl0vf1mwj9msl4cw0vkqn1smlsqbq4jr-source.drv' on 'ssh-ng://nix@cortana' failed: hash mismatch in fixed-output derivation '/nix/store/fl0vf1mwj9ms…
┃          specified: sha256-KPkEUpY6QkAXoGmum2wUKXlKehI7PLRhtNZVNQjJq+g=
┃             got:    sha256-3yuhOyW1Rqz4ddZ40z2ZzpAReZQFva0SL595XrnFB60=
```

which implies to me that just the single hash should work?
