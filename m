From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 10:06:23 +0000
Message-ID: <447265.c3351096660@nixpkgs.nixlore.dev>
In-Reply-To: <447265@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#issuecomment-3351096660
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can add a package called `claude-code-bin`, and then append one line `nix-update claude-code-bin --use-update-script --version "$version"` in `pkgs/by-name/cl/claude-code/update.sh`. Every time we update claude-code will auto update claude-code-bin.
This is just my personal opinion, what do you think?
