From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: Add crucial packages to the standard shell environment
Date: Sat, 21 Feb 2026 09:37:06 +0000
Message-ID: <489519.c3938516997@nixpkgs.nixlore.dev>
In-Reply-To: <489519@nixpkgs.nixlore.dev>
References: <489519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489519#issuecomment-3938516997
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ready to approve ? (I really would like to use bazel 8 without having to maintain local patches to my nixpkgs :) ).

I think after that (if you're interested) we should start discussing how we can make the bazel world more pleasant to use 
  * On Nix, e.g. easy ways to inject dependencies if needed) and
  * Upstream bazel : generally make it less hermeticity-leaky
  
(e.g. I want to carve out some time to get Nix as a CI platform that is used for BCR https://github.com/bazelbuild/continuous-integration/issues/2460 )
