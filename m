From: "petertrotman" <petertrotman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flow5: init at 7.55
Date: Fri, 24 Apr 2026 08:49:51 +0000
Message-ID: <504152.c4311864986@nixpkgs.nixlore.dev>
In-Reply-To: <504152@nixpkgs.nixlore.dev>
References: <504152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504152#issuecomment-4311864986
X-GitHub-Login: petertrotman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use this package and it opened but would crash when trying to calculate anything. It seems like flow5 assumes LP64 but openblas in nixos-unstable defaults to ILP64. Changing the openblas import to openblasCompat fixed the problem for me.

Could you sanity check that please, and change the package definition here before it gets merged?

Thanks
