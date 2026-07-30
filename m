From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: wrap in an FHS environment to fix the embedded bun
Date: Thu, 30 Jul 2026 16:08:06 +0000
Message-ID: <545426.c5133335719@nixpkgs.nixlore.dev>
In-Reply-To: <545426@nixpkgs.nixlore.dev>
References: <545426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545426#issuecomment-5133335719
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @philipmw for researching that! Sounds like a solid assessment. I've tested the new FHS `kiro-cli` package and the `kiro-cli-unwrapped` (which works for me I think due to `programs.nix-ld.enable = true;`) and both work great!
