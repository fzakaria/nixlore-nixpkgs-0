From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fooyin
Date: Wed, 03 Dec 2025 02:01:30 +0000
Message-ID: <467288.c3604708162@nixpkgs.nixlore.dev>
In-Reply-To: <467288@nixpkgs.nixlore.dev>
References: <467288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467288#issuecomment-3604708162
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra will not build this as it has an unfree dep (`libvgm`).
The last build was in 2024: https://hydra.nixos.org/job/nixos/unstable/nixpkgs.fooyin.x86_64-linux
