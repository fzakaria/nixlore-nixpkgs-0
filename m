From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: increase pnpm fetch retries; switch to `fetcherVersion` 4
Date: Tue, 23 Jun 2026 09:24:24 +0000
Message-ID: <534337.c4777718319@nixpkgs.nixlore.dev>
In-Reply-To: <534337@nixpkgs.nixlore.dev>
References: <534337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534337#issuecomment-4777718319
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a hash mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/g30hrq6r06azxp527sd4i249bg8c8ssd-tauri-plugin-turso-pnpm-deps.drv':
         specified: sha256-quVUYsT3u4UBhuJ75QQ4SEuW8MhGQ0vGhtwtUj/eKHs=
            got:    sha256-aqLyZcOy4BP+ogbZZ3+XND0t12vK1hi74jWfnU2y7mo=
error: Cannot build '/nix/store/9bd1ljjh4pfricz8d4sdybgwn8ylm1gp-tauri-plugin-turso-0.11.12.drv'.
```
