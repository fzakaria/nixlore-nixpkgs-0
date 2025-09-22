From: "JakeHillion" <JakeHillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx-loader: init scx-loader at 1.0.16
Date: Mon, 22 Sep 2025 15:13:02 +0000
Message-ID: <445224.c3319657509@nixpkgs.nixlore.dev>
In-Reply-To: <445224@nixpkgs.nixlore.dev>
References: <445224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445224#issuecomment-3319657509
X-GitHub-Login: JakeHillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the code [here](https://github.com/sched-ext/scx/blob/2d9839cb2675c95e8470760f3089cd21a98de797/tools/scx_loader/src/lib.rs#L22), seems like it's just an enum, if we do care about supporting C schedulers, updating the enum is an option?

Is that enum necessary anymore with the new config? I think the config should be the source of truth for what schedulers can be run, and it shouldn't be hardcoded. But I think that's a different discussion to having `scx_loader` as a NixOS service.
