From: "nomadium" <nomadium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mruby: 3.3.0 -> 4.0.0
Date: Sun, 10 May 2026 14:10:15 +0000
Message-ID: <512395.c4415488388@nixpkgs.nixlore.dev>
In-Reply-To: <512395@nixpkgs.nixlore.dev>
References: <512395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512395#issuecomment-4415488388
X-GitHub-Login: nomadium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds 

> darwin failures are expected, please consider setting `meta.broken = stdenv.hostPlatform.isDarwin;` https://hydra.nixos.org/build/327046124 https://hydra.nixos.org/build/327046118

For now, I marked it as broken in Darwin since it has been failing to build for months (since Nov 2025) but I'll investigate it later if I can fix it or report the issue at upstream.
