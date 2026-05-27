From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitoxide - Command Injection via Partial .gitmodules Override in gix-submodule
Date: Wed, 27 May 2026 15:13:22 +0000
Message-ID: <524783.c4555875954@nixpkgs.nixlore.dev>
In-Reply-To: <524783@nixpkgs.nixlore.dev>
References: <524783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524783#issuecomment-4555875954
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The versioning in https://github.com/GitoxideLabs/gitoxide/security/advisories/GHSA-f26g-jm89-4g65 is a bit weird as one is from the `gix-submodule`'s crate and the other one is from the `gix`'s crate. 
The `unstable-` and `release-26.05` branches are fine as they are already on the latest version. Will draft a backport for the `release-25.11`.
This should be resolved with version `0.52.1`+.
