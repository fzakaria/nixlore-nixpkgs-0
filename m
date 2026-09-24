From: "linusemr618" <linusemr618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Thu, 24 Sep 2026 12:50:54 +0000
Message-ID: <557198.c5814462154@nixpkgs.nixlore.dev>
In-Reply-To: <557198@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#issuecomment-5814462154
X-GitHub-Login: linusemr618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone,
if found some time to address some of your issues. Here is what I have done:
1. Add @utopiatopia as a maintainer of this package. I couldn't add @CameronCandau because you are not in the `maintainers-list.nix` yet.
2. Add darwin support for this package. The hash probably has to be updated, but I currently cannot run darwin builds.
3. Instead of running `bun add` in the build script, I added a source patch to declare the missing deps as `dependencies` instead of `optionallDependencies`.
