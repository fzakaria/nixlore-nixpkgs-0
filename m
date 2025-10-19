From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine, qjson, liblastfm: fix build failure with cmake 4
Date: Sun, 19 Oct 2025 07:18:46 +0000
Message-ID: <452435.r3353982299@nixpkgs.nixlore.dev>
In-Reply-To: <452435@nixpkgs.nixlore.dev>
References: <452435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452435#pullrequestreview-3353982299
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks reasonable. I did not check the build, i trust the `nixpkgs-review` done by @Sigmanificient for that.

I did double-check upstream for potential better fixes, and came back empty-handed. Tbh i am surprised this is even possible to resurrect this easily, these dependencies are *quite* crusty. Qt5 is EOL, `liblastfm` is abandoned upstream, and `qjson` is tracking a fork of the original (abandoned) sourceforge repository (we should maybe fix the meta homepage for that, but that is a different orthogonal change).

Personally i'd just remove all of this stuff, but there is no harm in fixing it even if it is being removed in the near future, the work is already done. Thank you!

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
