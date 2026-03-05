From: "name-tar-xz" <name-tar-xz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Thu, 05 Mar 2026 12:33:57 +0000
Message-ID: <483360.c4004745774@nixpkgs.nixlore.dev>
In-Reply-To: <483360@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#issuecomment-4004745774
X-GitHub-Login: name-tar-xz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scx-loader only supports a subset of all scx schedulers which are listed [here](https://github.com/sched-ext/scx-loader/blob/c21306e11f44670dbd2f8e0b2030468e736a051c/crates/scx_loader/src/main.rs#L113). Adding more schedulers would require patching it for each new scheduler (eg: https://github.com/sched-ext/scx-loader/pull/36, https://github.com/sched-ext/scx-loader/pull/9). So it wouldn't be able to replace the nixos module without patches.
