From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: init at 1.0.0-beta.13
Date: Wed, 14 Jan 2026 19:37:02 +0000
Message-ID: <468728.c3751273294@nixpkgs.nixlore.dev>
In-Reply-To: <468728@nixpkgs.nixlore.dev>
References: <468728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468728#issuecomment-3751273294
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ⋉ RUST_BACKTRACE=full stremio
> 2026-01-14T19:22:15.251076Z  INFO xkbcommon_dl: Failed loading `libxkbcommon-x11.so.0`. Error: CantOpen(DlOpen { desc: "libxkbcommon-x11.so.0: cannot open shared object file: No such file or directory" })    
> 2026-01-14T19:22:15.251118Z  INFO xkbcommon_dl: Failed loading `libxkbcommon-x11.so`. Error: CantOpen(DlOpen { desc: "libxkbcommon-x11.so: cannot open shared object file: No such file or directory" })
> ```

Does this still happen with https://github.com/NixOS/nixpkgs/commit/e7fb8c7d8e7516a51f135e10cbe655c22fb707dd or the change described in https://github.com/NixOS/nixpkgs/pull/468728#issuecomment-3688321006?
