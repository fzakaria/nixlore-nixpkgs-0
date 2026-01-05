From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.botan-low: Enable testcases again
Date: Mon, 05 Jan 2026 19:39:51 +0000
Message-ID: <472498.c3711837574@nixpkgs.nixlore.dev>
In-Reply-To: <472498@nixpkgs.nixlore.dev>
References: <472498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472498#issuecomment-3711837574
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'm also just thinking should I propose a change to upstream botan-low project, to skip the test if the CPU in runtime environment does not have support for random instructions
