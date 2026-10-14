From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.websockets: use pytestCheckHook to actually disable tests
Date: Wed, 14 Oct 2026 13:37:46 +0000
Message-ID: <540345.c6169667599@nixpkgs.nixlore.dev>
In-Reply-To: <540345@nixpkgs.nixlore.dev>
References: <540345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540345#issuecomment-6169667599
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: PR #525430 finally handles both `dontUseUnittestDiscover == false` and `dontUseUnittestDiscover == true`, and is now ready for review.
