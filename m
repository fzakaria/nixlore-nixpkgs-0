From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix on aarch64-darwin (all nix versions probably)
Date: Fri, 09 Jan 2026 11:08:09 +0000
Message-ID: <476794.c3728459843@nixpkgs.nixlore.dev>
In-Reply-To: <476794@nixpkgs.nixlore.dev>
References: <476794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476794#issuecomment-3728459843
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some other tests seem to be flaky (on aarch64-darwin), in particular `ca / nix-shell`.  Hydra hit that now again, but it succeeded when retried: https://hydra.nixos.org/build/318599533#tabs-buildsteps
