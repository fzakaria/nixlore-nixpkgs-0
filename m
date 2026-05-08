From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] om: init at 0.1.6
Date: Fri, 08 May 2026 23:11:08 +0000
Message-ID: <518126.r4255918983@nixpkgs.nixlore.dev>
In-Reply-To: <518126@nixpkgs.nixlore.dev>
References: <518126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518126#pullrequestreview-4255918983
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

lgtm although I don't really see a reason for this program to be included in Nixpkgs as it doesn't really meet the guidelines https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package. Specifically: > How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. 

This package seems to be basically a wrapper around `mount`.  While its difficult to ascertain a packages popularity and potential use given that its on codeberg and is less discoverable and metrics like stars mean less, the crates.io download information https://crates.io/crates/om-rs isn't super compelling.

My concern here is that the package will not be used/isn't popular enough/is too niche.
