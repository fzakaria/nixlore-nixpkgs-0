From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vesktop
Date: Tue, 06 Jan 2026 13:29:24 +0000
Message-ID: <476669.c3714704341@nixpkgs.nixlore.dev>
In-Reply-To: <476669@nixpkgs.nixlore.dev>
References: <476669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476669#issuecomment-3714704341
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i still get the same error today when i try to update my nixos-unstable gaming machine, so this is not fixed. Note that the bug report states using nixos-unstable.

This is fixed on `master`. Due to the way channels work, it will always take a few days for the changes to reach nixos-unstable. There is nothing else we can do here, except wait for the release to progress.

You can look at the workarounds above, if you can't wait or can't remove vesktop from your config temporarily. I personally always keep a flake input for the current stable release so I can swap out packages if needed.
