From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: 1.3 -> 1.6
Date: Sun, 08 Feb 2026 19:19:06 +0000
Message-ID: <488370.c3868021219@nixpkgs.nixlore.dev>
In-Reply-To: <488370@nixpkgs.nixlore.dev>
References: <488370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488370#issuecomment-3868021219
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I noticed about 1.5 is that it does not like to run with mangohud enabled. I needed to use `env MANGOHUD=0 nix run -L .#material-maker`, otherwise the program hangs after a few seconds.
