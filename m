From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Fri, 09 Jan 2026 13:06:30 +0000
Message-ID: <477797.c3728843945@nixpkgs.nixlore.dev>
In-Reply-To: <477797@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#issuecomment-3728843945
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason why aarch64-darwin and x86_64-darwin aren't in supported platforms?

EDIT: Builds fine on aarch64-darwin incidentally: `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build -A netgen-vlsi`
