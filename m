From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.pillow-heif: fix build with libheif 1.23.7
Date: Sun, 08 Nov 2026 14:24:31 +0000
Message-ID: <581655.r5818243970@nixpkgs.nixlore.dev>
In-Reply-To: <581655@nixpkgs.nixlore.dev>
References: <581655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581655#pullrequestreview-5818243970
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Normally this should probably target staging-next-26.05, but I've looked into the patch once more and it generally improves compatibility with a wide range of libheif versions, so it should be fine to target release-26.05. Just to make sure I also confirmed that python3Packagespillow-heif builds fine with libheif 1.23.6 we still have on release-26.05 (since the bump to 1.23.7 currently is in staging-next-26.05).

Reviewed-by: hesiod <hesiod@users.noreply.github.com>
