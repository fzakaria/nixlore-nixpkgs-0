From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace CoreUtils in Stdenv with Uutils-CoreUtils in stdenv and other tools
Date: Sun, 07 Sep 2025 07:18:39 +0000
Message-ID: <440833.c3263552322@nixpkgs.nixlore.dev>
In-Reply-To: <440833@nixpkgs.nixlore.dev>
References: <440833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440833#issuecomment-3263552322
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is far too early to be using uutils-coreutils in stdenv, the best we can do is an alternate package set as in #439351 for stabilization/testing. Only when substantial milestones are passed (like building a minimal ISO with uutils-coreutils) then this becomes more viable.
