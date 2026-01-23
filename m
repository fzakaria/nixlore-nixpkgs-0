From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vfkit: 0.6.1 -> 0.6.3
Date: Fri, 23 Jan 2026 23:08:02 +0000
Message-ID: <483197.r3700070056@nixpkgs.nixlore.dev>
In-Reply-To: <483197@nixpkgs.nixlore.dev>
References: <483197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483197#pullrequestreview-3700070056
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Very nice, thank you! 

Had the [update script fail just 4 days ago](https://nixpkgs-update-logs.nix-community.org/vfkit/2026-01-20.log) due to a dependency, maybe related to GCC 15?

Anyway, that seems to be fixed now. Could reproduce your results with `nix-update -u vfkit`.

Reviewed-by: phaer <phaer@users.noreply.github.com>
