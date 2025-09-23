From: "gammieduncan" <gammieduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Tue, 23 Sep 2025 04:55:03 +0000
Message-ID: <442479.c3322410222@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3322410222
X-GitHub-Login: gammieduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ugh bash.
> 
> @gammieduncan thank you for diving into this! Would you mind restricting changes to just what you did for the CUDA setup hook for a short-term fix? Otherwise I fear we’re looking at enough rebuilds to need to target staging and a whole mess of other improvements to be made which will take ages to get approval for.

Yes, this commit resolved the original issue: https://github.com/NixOS/nixpkgs/commit/64169e994ab641838b9ca76f9a642613f674bd90

Would you like me to revert to that for a short-term fix / to merge the PR? I saw @SomeoneSerge had some suggestions about longer-term adjustments that I could either work out in this PR, or save for another issue
