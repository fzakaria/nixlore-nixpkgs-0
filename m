From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages: remove unused stdenv argument
Date: Thu, 04 Jun 2026 20:19:04 +0000
Message-ID: <528088.r4431147221@nixpkgs.nixlore.dev>
In-Reply-To: <528088@nixpkgs.nixlore.dev>
References: <528088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528088#pullrequestreview-4431147221
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see nothing obviously wrong with this change, and it certainly helps with overriding, but I don't know if this is a Chesterson's fence.

Note that overriding `qt6Packages` doesn't also automatically override `kdePackages`, and `qt6Packages` takes `kdePackages` as a dependency, so there's still some footgun potential here, even ignoring the whole `pkgsHostTarget` thing.
