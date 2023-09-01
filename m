From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: show warning and continue on self import
Date: Fri, 01 Sep 2023 16:32:49 +0000
Message-ID: <252806.c1703018573@nixpkgs.nixlore.dev>
In-Reply-To: <252806@nixpkgs.nixlore.dev>
References: <252806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252806#issuecomment-1703018573
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I actually pointed this out in the original PR making `disabledModules` work recursively: https://github.com/NixOS/nixpkgs/pull/76857#issuecomment-575307511, and it even comes with a fix in case it was necessary in the future!

The fix from my comment there does seem a bit simpler and works differently (Edit: never mind, it's pretty much the same). Could you compare the two and also measure performance? I think it's important this doesn't slow evaluations down by too much.
