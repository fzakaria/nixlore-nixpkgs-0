From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qr-backup: use graphicsmagick-imagemagick-compat, drop reference to pkgs
Date: Wed, 25 Nov 2026 18:25:51 +0000
Message-ID: <593136.r6062853238@nixpkgs.nixlore.dev>
In-Reply-To: <593136@nixpkgs.nixlore.dev>
References: <593136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593136#pullrequestreview-6062853238
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can reproduce the failure and verify the fix.

Interestingly, this PR also appears to reduce the build time for `pkgs.qr-backup` on my system from 20 minutes to just over 1 minute  (compared to 14991153ee0d), and the time it takes `qr-backup` to process a 1M random test file from 25 minutes to 9 minutes  (compared to 14991153ee0d).

The absurdly slow processing appears to be preexisting and related to za3k/qr-backup#79.

Everything else appears fully functional.

Reviewed-by: acuteaangle <acuteaangle@users.noreply.github.com>
