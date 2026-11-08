From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetty: migrate to buildMavenPackage
Date: Sun, 08 Nov 2026 14:53:00 +0000
Message-ID: <583656.r5818335683@nixpkgs.nixlore.dev>
In-Reply-To: <583656@nixpkgs.nixlore.dev>
References: <583656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583656#pullrequestreview-5818335683
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built the package on x86_64-linux and ran the Jetty demo app successfully. I used the same JDK used to build the package.

I like the direction this package is taking. That said, I don't actually use Jetty. Downloading 1+ GB of dependencies that I don't need, to maintain a package I don't use is not a great use of my time. Not to mention that I know absolutely nothing about Maven, and even less so about it's integration with Nix. This is all to say that I believe it's a good time for me to step down as maintainer of this package. It's time for a more appropriate maintainer to pick this up.

Reviewed-by: emmanuelrosa <emmanuelrosa@users.noreply.github.com>
