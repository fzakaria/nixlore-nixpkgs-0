From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: disable `allowAliases` in the pinned pkgs instance
Date: Thu, 21 Aug 2025 15:57:31 +0000
Message-ID: <435597.r3141331226@nixpkgs.nixlore.dev>
In-Reply-To: <435597@nixpkgs.nixlore.dev>
References: <435597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435597#pullrequestreview-3141331226
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think disabling aliases here is a good thing in general. It would also allow us to better integrate `ci/supportedVersions.nix` into `ci/default.nix`. Not sure if we want to, but I remember trying to do that at first, then having to disable aliases for that (they are disabled in `supportedVersions.nix` now) and then realizing treefmt will throw up for them.

So yeah, let's do this.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
