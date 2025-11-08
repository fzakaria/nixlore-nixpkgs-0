From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cuda_compat: failed to build after nixpkgs update
Date: Sat, 08 Nov 2025 13:29:14 +0000
Message-ID: <458799.c3506543987@nixpkgs.nixlore.dev>
In-Reply-To: <458799@nixpkgs.nixlore.dev>
References: <458799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458799#issuecomment-3506543987
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this definitely still happens to me with just `nixpkgs-review pr 459164 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`. I wonder if that's a nixpkgs-review bug then, if it sets `allowUnsupportedSystems`, and if it's anyway consistent with any sane scenario that the package tries to build and then fails because it doesn't have `$src`?
