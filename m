From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Wed, 07 Jan 2026 08:43:49 +0000
Message-ID: <443520.c3717856984@nixpkgs.nixlore.dev>
In-Reply-To: <443520@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#issuecomment-3717856984
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update: I change them to use https://github.com/deepin-community/aic8800, which is modified by myself to make it works on NixOS. I have been using it for months on my Radxa Q6A and it works will.

We(deepin&radxa&some other vendors) have still not got any feedback from AIC about the firmware's redistributable license in legel, but we(deepin) have the confidence that they won't want to sue us(laugh). So I also copy to deepin's repo and just mark it as unfree in the PR.

The latest commit is signed-off by my deepin's email.

This is the best I can do at this stage. Thank you everyone.

---

tips: for who want to use it on your device now, ref: https://github.com/Cryolitia/nixos-config/blob/de29451e2f2d1460e6686e4151ed7845ecc6daac/hosts/q6a/common.nix#L34-L49
