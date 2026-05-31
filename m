From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.triton: hardcode CC for runtime JIT compilation
Date: Sun, 31 May 2026 12:43:10 +0000
Message-ID: <526003.c4586719103@nixpkgs.nixlore.dev>
In-Reply-To: <526003@nixpkgs.nixlore.dev>
References: <526003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526003#issuecomment-4586719103
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the submission!

As #519925 will already lead to a full rebuild of `triton` and its consumers, I cherry picked your commit and included it there.
As such, it should end up on `master` sooner that if we would have gone through a full `staging` cycle.
