From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusePackages: eval and build
Date: Tue, 26 Aug 2025 18:20:02 +0000
Message-ID: <437198.r3156803273@nixpkgs.nixlore.dev>
In-Reply-To: <437198@nixpkgs.nixlore.dev>
References: <437198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437198#pullrequestreview-3156803273
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica could you elaborate why we need `fusePackages` if we have all of these (fuse2 and fuse3) exposed at the top-level already?

Would it be enough to just do `inherit (callPackage ...) fuse fuse2 fuse3;` or so?
