From: "ArtifyCZ" <ArtifyCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resonarium: init at 0.0.11
Date: Thu, 14 May 2026 20:52:21 +0000
Message-ID: <520195.r4293344968@nixpkgs.nixlore.dev>
In-Reply-To: <520195@nixpkgs.nixlore.dev>
References: <520195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520195#pullrequestreview-4293344968
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some GitHub Actions checks failed.

Also, I think the project seems quite immature, they themselves state it is still in development, has a really low number of commits, ~~and just a few stars~~, and I am not sure whether it will have enough users to have it in the nixpkgs repo. As you know, there is a cost to adding a package, specifically in CI, building and caching binaries.

Shouldn't this maybe rather be published in the [Nix User Repository (NUR)](https://github.com/nix-community/nur)?

_Note that this comment is based on [pkgs/README.md#quick-start-to-adding-a-package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package)._

EDIT: Yeah, sorry about the stars, @wegank is right. The latest release, the one you wanna initiate at, has been released almost a year ago in June 2025 and I am not sure if it is okay. In its README.md it is said to be unstable.
