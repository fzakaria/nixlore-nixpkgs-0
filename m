From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Sat, 28 Feb 2026 13:16:01 +0000
Message-ID: <463029.r3870439302@nixpkgs.nixlore.dev>
In-Reply-To: <463029@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#pullrequestreview-3870439302
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code-wise LGTM, also tested local activation and with `--target-host`.

I will merge this next week since the recent changes in `run_wrapper` may still result in breakages (and I don't want to mix up error reports). Please remind me @raboof if I forget.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
