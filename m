From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy{,Packages}: move into python Packages
Date: Mon, 08 Dec 2025 18:38:09 +0000
Message-ID: <468955.r3553553778@nixpkgs.nixlore.dev>
In-Reply-To: <468955@nixpkgs.nixlore.dev>
References: <468955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468955#pullrequestreview-3553553778
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff looks good to me. I confirmed that none of the sources changed, and that `pkgs.mopidy` still builds. I did not verify all aliases in detail.

I also confirmed that running the `mopidy` binary from a `python3.withPackages (ps: [ps.mopidy ps.mopidy-local])` works and loads the `mopidy-local` extension. (Which running `pkgs.mopidy` alone does not.)

Reviewed-by: ruuda <ruuda@users.noreply.github.com>
