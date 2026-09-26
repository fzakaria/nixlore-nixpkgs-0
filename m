From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: can't run actions that contain hashFiles() function
Date: Sat, 26 Sep 2026 17:18:31 +0000
Message-ID: <566909.c5848250686@nixpkgs.nixlore.dev>
In-Reply-To: <566909@nixpkgs.nixlore.dev>
References: <566909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566909#issuecomment-5848250686
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 no, I used the latest version on nixos-26.05 channel and this is still happening.

The https://github.com/actions/runner/issues/4737 issue also confirms that runner still requires nodejs 20.

It looks like the (likely LLM generated) change removed symlink without author questioning why it was there and if it is still needed.

Now GitHub's policy to depreciate old releases (the reason that made me (and probably others) to perform upgrade) ensured that there's no working version currently so i can't even roll back.
