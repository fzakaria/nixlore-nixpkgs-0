From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.sidekick-nvim: init at 2025-09-27
Date: Mon, 29 Sep 2025 08:05:53 +0000
Message-ID: <446983.c3345572780@nixpkgs.nixlore.dev>
In-Reply-To: <446983@nixpkgs.nixlore.dev>
References: <446983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446983#issuecomment-3345572780
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, but I meant for my local call of nixpkgs-review. Anyway, seems like it was just some problem on my side.

`nixpkgs-review` gets a list of packages to build based on what hydra would build. This is not your fault, it's just unintuitive. I provided `--package vimPlugins.sidekick-nvim` argument to nixpkgs-review, which skipped evaluation entirely and built only specified package
