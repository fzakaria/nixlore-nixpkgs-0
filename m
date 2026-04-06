From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playwright-driver.browsers: Chromium and WebKit are broken
Date: Mon, 06 Apr 2026 05:36:45 +0000
Message-ID: <507112.c4190518782@nixpkgs.nixlore.dev>
In-Reply-To: <507112@nixpkgs.nixlore.dev>
References: <507112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507112#issuecomment-4190518782
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no `--browser-arg` option. Anyway actually I find - that just using `chromium` in nix-shell gives the same error with or without `--disable-gpu`, so this is not a bug of playwright. However, if I run `/nix/store/kxvh0xhbfgi49am2j42a0af4b1ckjn86-chromium-146.0.7680.164/bin/chromium` outside nix-shell, it is fine, so there is something in the nix-shell env that caused this.
