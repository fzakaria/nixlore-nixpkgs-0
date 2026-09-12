From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-bin: relax the setuptools bound
Date: Sat, 12 Sep 2026 12:20:42 +0000
Message-ID: <552970.c5645845928@nixpkgs.nixlore.dev>
In-Reply-To: <552970@nixpkgs.nixlore.dev>
References: <552970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552970#issuecomment-5645845928
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by #557493, which updated `torch-bin` to 2.13.0. The new wheel metadata requires `setuptools>=77.0.3` instead of `setuptools<82`, so nixpkgs' setuptools 83 now satisfies the requirement and `pythonRelaxDeps` is no longer needed

Assisted-by: OpenCode (gpt-5.6-sol). I reviewed this comment and take responsibility for it
