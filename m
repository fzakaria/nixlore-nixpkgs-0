From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Hash overriding of fetcher-constructed FODs?
Date: Mon, 17 Nov 2025 19:11:08 +0000
Message-ID: <459651.c3543464338@nixpkgs.nixlore.dev>
In-Reply-To: <459651@nixpkgs.nixlore.dev>
References: <459651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459651#issuecomment-3543464338
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After two days of infinite recursion, I made PR #462034 to show that `fetchFromGitHub` can still switch between `fetchgit` and `fetchzip` dynamically after each `<pkg>.overrideAttrs` -- at the cost of ~15%~ ~10%~ 9% more CPU time for a full `pkgs` evaluation.

- #462034
