From: "smissingham" <smissingham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-desktop: fix canvas 3.1.0 GCC 15+ build failure
Date: Mon, 05 Oct 2026 22:49:35 +0000
Message-ID: <569777.c6004780084@nixpkgs.nixlore.dev>
In-Reply-To: <569777@nixpkgs.nixlore.dev>
References: <569777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569777#issuecomment-6004780084
X-GitHub-Login: smissingham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me on aarch64-darwin, tested basic functionality.

Anyone else wanting to, can test by running following (assuming you've enabled flakes)

`nix run github:kashw2/nixpkgs/filen-desktop-canvas-fix#filen-desktop`
