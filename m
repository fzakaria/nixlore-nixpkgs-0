From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.customisation.callPackageWith: fix line number interpolation
Date: Fri, 22 Aug 2025 18:02:22 +0000
Message-ID: <435941.c3215185974@nixpkgs.nixlore.dev>
In-Reply-To: <435941@nixpkgs.nixlore.dev>
References: <435941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435941#issuecomment-3215185974
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would that there were a test of this.

Tested for real in https://github.com/NixOS/nixpkgs/pull/435928, works. But yeah a lib test would be nice in principle. Although... you'd be quickly discovering that `callPackagesWith` is lacking this kind of error reporting. So this will certainly lead to more work... :D
