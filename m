From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pyotb:_2.1.0_=E2=86=92_2.2.1?=
Date: Sun, 21 Jun 2026 16:30:38 +0000
Message-ID: <533755.c4762595371@nixpkgs.nixlore.dev>
In-Reply-To: <533755@nixpkgs.nixlore.dev>
References: <533755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533755#issuecomment-4762595371
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @sikmir !

Thanks for updating the package.

I assume that NumPy version > 2 should still work, because we are building OTB from source so whichever numpy version we pass that should likely work I guess. 

Ideally if we can just relax the pyotb dependency check for numpy then it should build fine for NumPy version > 2, we probably then don't need to fix it to numpy version to 1.x.x and disable it for python 3.13. However I might be missing some context let me know what you think.
