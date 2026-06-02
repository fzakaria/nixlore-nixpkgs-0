From: "programmerHaaks" <programmerHaaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fauilure due to url error
Date: Tue, 02 Jun 2026 18:08:20 +0000
Message-ID: <526915.c4605642430@nixpkgs.nixlore.dev>
In-Reply-To: <526915@nixpkgs.nixlore.dev>
References: <526915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526915#issuecomment-4605642430
X-GitHub-Login: programmerHaaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's failing is pulling a patch from a PR on the VCVRack repo ( https://github.com/VCVRack/Rack/pull/1944.patch ). That PR is gone (and there are no PRs listed open or closed), so it will never work. The last commit in the VCV Rack repo is 7 months ago, so I don't know if the PR was merged or what the situation is.

The commit in nixpkgs that introduced pulling a patch from that PR is https://github.com/NixOS/nixpkgs/commit/526f5a1c0c9a8c71be3924bbec2dd7aced355f63 by @afh
