From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.triton-bin: fails to find /sbin/ldconfig, torch.compile doesn't work for torch-bin as a result
Date: Tue, 07 Apr 2026 21:39:01 +0000
Message-ID: <426296.c4202356771@nixpkgs.nixlore.dev>
In-Reply-To: <426296@nixpkgs.nixlore.dev>
References: <426296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426296#issuecomment-4202356771
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@GaetanLepage](https://github.com/GaetanLepage) Should I keep @ ing you?

Yes, sorry. I'm quite busy lately.
[As Nick mentioned it](https://github.com/NixOS/nixpkgs/pull/504354#discussion_r3012181527), my solution is not enough and we need to properly patch the driver path in `triton`.
