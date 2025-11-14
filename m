From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Fri, 14 Nov 2025 05:15:43 +0000
Message-ID: <461159.c3530868968@nixpkgs.nixlore.dev>
In-Reply-To: <461159@nixpkgs.nixlore.dev>
References: <461159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461159#issuecomment-3530868968
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kamillaova I also had that idea, but wasn't sure whether to include it since `boot.kernelParams` can have a lot of values and looking for a prefix on each of them felt possibly a bit too perf-heavy for some reason... in retrospect that was definitely an unnecessary micro-optimization, so thanks for the suggestion.
