From: "tpansino" <tpansino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_18.compiler-rt: fix Darwin build
Date: Tue, 16 Jun 2026 22:31:47 +0000
Message-ID: <523142.c4724175041@nixpkgs.nixlore.dev>
In-Reply-To: <523142@nixpkgs.nixlore.dev>
References: <523142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523142#issuecomment-4724175041
X-GitHub-Login: tpansino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What work remains on getting this merged? Is there any help needed?

As referenced in the linked issue above, `bitwarden-desktop` is currently broken on Darwin 26.05. I can get it to build with this patch, but then it fails to sign properly. I'm guessing an official build once this is merged would fix that.
