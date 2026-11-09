From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-26.05] Revert "openssh: make patch conditional on !linkOpenssl"
Date: Mon, 09 Nov 2026 19:22:28 +0000
Message-ID: <585603.c6749218063@nixpkgs.nixlore.dev>
In-Reply-To: <585603@nixpkgs.nixlore.dev>
References: <585603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585603#issuecomment-6749218063
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've built all of `openssh.tests` on x86_64-linux (thanks to staging-next-26.05 having started recently, most things are cached :D). let me know if there are other things to test. given the sheer simplicity of this patch, im not too concerned about breakage though.
