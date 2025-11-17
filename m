From: "aadnrs" <aadnrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-vmr: correct the broken platform entry
Date: Mon, 17 Nov 2025 05:37:45 +0000
Message-ID: <462215.c3540063637@nixpkgs.nixlore.dev>
In-Reply-To: <462215@nixpkgs.nixlore.dev>
References: <462215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462215#issuecomment-3540063637
X-GitHub-Login: aadnrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed the abstract packages work just fine.

However a source build would still be preferred in the future.

> Unfortunately it's not a cross-compile, so the host is still x86_64-darwin.

If I understand this correctly, Rosetta is used on a `aarch64-darwin` system to run the `x86_64-darwin` version of Nix, and that is what causing the issues when building dotnet for `x86_64-darwin`?

Shall I open an issue that mentions this PR? Since it's more of a discussion at this point.
