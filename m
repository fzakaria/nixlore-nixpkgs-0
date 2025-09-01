From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars: work around content-addressed output path shenanigans
Date: Mon, 01 Sep 2025 19:23:46 +0000
Message-ID: <439003.c3243135890@nixpkgs.nixlore.dev>
In-Reply-To: <439003@nixpkgs.nixlore.dev>
References: <439003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439003#issuecomment-3243135890
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it'd only make sense to apply a workaround in replaceVars if running into this in out-of-tree overrides is common and preventing people testing enabling content addressing by default.

If ROCm is indeed the only group of packages that does this then I suppose that is preferable, I don't have the experience or the Nix grepping skills to confirm that, so I opted for putting up the all-encompassing solution for debate. For out-of-tree overrides we probably don't have very accurate metrics, right?

> This build helper is an innocent bystander. As I read it, anyway.

Indeed it is, the original description also mentions that all of this really isn't `replaceVar`s fault.
