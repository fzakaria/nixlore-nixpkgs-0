From: "gammieduncan" <gammieduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Tue, 23 Sep 2025 15:36:55 +0000
Message-ID: <442479.c3324552319@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3324552319
X-GitHub-Login: gammieduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would you like me to revert to that for a short-term fix / to merge the PR? I saw @SomeoneSerge had some suggestions about longer-term adjustments that I could either work out in this PR, or save for another issue
> 
> I'd prefer that work happens in a separate PR; we definitely need a canonicalized version of all the CMake arguments for cases where we need to invoke CMake manually when building a Python package (among other things), but I think that's out of the scope for this particular issue.

Makes sense @ConnorBaker, and thanks. I've reverted to the previous commit that solves the immediate issue.
