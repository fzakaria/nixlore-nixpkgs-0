From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Wed, 27 Aug 2025 13:27:42 +0000
Message-ID: <436806.r3159797197@nixpkgs.nixlore.dev>
In-Reply-To: <436806@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#pullrequestreview-3159797197
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

**issue**: package should not be merged

I don't believe animindustry should be merged into nixpkgs because it is not an actively developed package and upstream has finished development.

- https://github.com/Anuken/animdustry/releases/tag/v1.2

Generally in nixpkgs, we want to keep projects with upstreams that can be contacted for fixes, it seems that this project has been soft sunsetted (only receiving maintenance fixes on the development branch)

In addition, even though gpl3 is listed as the license, I am heavily suspicious of game assets which the GPL3 may or may not apply too (or very well be copyrighted material not held by the project author). 

Since the license information for this project is not well documented, it either needs to be guarded by `lib.licenses.unfree` or not merged. 

Since you've already created this derivation builder, you can re-use it in your personal configuration or publish it as a flake.
