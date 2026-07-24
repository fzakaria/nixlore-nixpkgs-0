From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assimp: never treat warnings as fatal
Date: Fri, 24 Jul 2026 16:58:34 +0000
Message-ID: <538300.c5072339957@nixpkgs.nixlore.dev>
In-Reply-To: <538300@nixpkgs.nixlore.dev>
References: <538300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538300#issuecomment-5072339957
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as per https://github.com/NixOS/nixpkgs/pull/545260#discussion_r3646741144 (which we agree with), we've switched from patching to just disabling -Werror instead. there's just not a ton of utility to having it yell at us with compiler and library upgrades, and we might as well avoid dealing with this now and forever in the future. (we should still probably do the devendoring in #538296, but it's no longer important since the vendored code was also failing due to -Werror).
