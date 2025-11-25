From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Tue, 25 Nov 2025 11:41:22 +0000
Message-ID: <445672.c3575230888@nixpkgs.nixlore.dev>
In-Reply-To: <445672@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#issuecomment-3575230888
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but I agree with @wolfgangwalther that the `iserv-proxy = { … }` argument is awkward and best redesigned. I think I have an idea on how to do it. In principle, I'd be fine with merging this, and I try to implement that in a follow up. We are going to be on unstable for a while now, so we can afford to do that :)

WDYT @wolfgangwalther?
