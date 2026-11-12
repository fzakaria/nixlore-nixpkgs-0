From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored copies of aws-lc in Rust crates
Date: Thu, 12 Nov 2026 10:56:02 +0000
Message-ID: <570938.c6821678568@nixpkgs.nixlore.dev>
In-Reply-To: <570938@nixpkgs.nixlore.dev>
References: <570938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570938#issuecomment-6821678568
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether this is relevant to the discussion, but `matrix-tuwunel` doesn't build anymore complaining that it can't find a system installation of aws-lc.  See the [Hydra failure](https://hydra.nixos.org/build/352621519):
> AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.

CC: @scvalex
