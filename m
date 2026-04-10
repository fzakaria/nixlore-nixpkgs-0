From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gts: fix Darwin build by setting -std=gnu17.
Date: Fri, 10 Apr 2026 15:25:06 +0000
Message-ID: <508619.c4224823020@nixpkgs.nixlore.dev>
In-Reply-To: <508619@nixpkgs.nixlore.dev>
References: <508619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508619#issuecomment-4224823020
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh. No, conditionalising the attr doesn't even help with rebuilds, as `NIX_CFLAGS_COMPILE` wasn't being set before, so without conditionalising the whole attrset (yuck) it'll just have to eat the rebuilds. Oh well.
