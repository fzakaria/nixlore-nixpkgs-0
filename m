From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpz: init at 2.1.1
Date: Sat, 25 Jul 2026 22:16:37 +0000
Message-ID: <545358.c5080802230@nixpkgs.nixlore.dev>
In-Reply-To: <545358@nixpkgs.nixlore.dev>
References: <545358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545358#issuecomment-5080802230
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, my question was a little unclear.  Is there a good way to (during the build process) test if the executable actually works (i.e. a useless CLI flag or something)?  The issue is that we usually do this by checking something like `mpz --version`, but in this case, that command outputs errors along with the actual version information, so it's tricky.  Also, you should check out [nixpkgs-review-gha](https://github.com/Defelo/nixpkgs-review-gha), which lets you check if your PR builds on other devices you might not have access to.
