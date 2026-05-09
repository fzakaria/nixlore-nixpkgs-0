From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mruby: 3.3.0 -> 4.0.0
Date: Sat, 09 May 2026 23:09:04 +0000
Message-ID: <512395.c4413916698@nixpkgs.nixlore.dev>
In-Reply-To: <512395@nixpkgs.nixlore.dev>
References: <512395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512395#issuecomment-4413916698
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin failures are expected, please consider setting `meta.broken = stdenv.hostPlatform.isDarwin;`
https://hydra.nixos.org/build/327046124
https://hydra.nixos.org/build/327046118
