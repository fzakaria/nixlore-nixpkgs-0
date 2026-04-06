From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playwright-driver.browsers: Chromium and WebKit are broken
Date: Mon, 06 Apr 2026 05:27:59 +0000
Message-ID: <507112.c4190495212@nixpkgs.nixlore.dev>
In-Reply-To: <507112@nixpkgs.nixlore.dev>
References: <507112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507112#issuecomment-4190495212
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@UlyssesZh can you test webkit gtk support in https://github.com/NixOS/nixpkgs/pull/507176 ? As for the chromium can you test if it works with `nix-shell -p playwright-test playwright-driver.browsers --run 'playwright cr --browser-arg=--disable-gpu https://nixos.org'`, the problem might be specific to your machine gpu setup.
