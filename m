From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: Enable generation of pkg-config .pc file so dependents can find it
Date: Mon, 06 Jul 2026 14:12:04 +0000
Message-ID: <538775.c4893787208@nixpkgs.nixlore.dev>
In-Reply-To: <538775@nixpkgs.nixlore.dev>
References: <538775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538775#issuecomment-4893787208
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `nixpkgs-review` here wasn't very successful, outputting almost all packages as failed with an error that it couldn't fetch logs. That's probably not related to this PR at all.

So I built `NIX_PATH=nixpkgs=. nix-build --no-out-link '<nixpkgs>' -A cloudcompare` whose various dependencies depend on `glog` and that built.

With that, I'll merge here; if there's a trouble with a downstream package being newly confused by the `.pc` file existing again, please ping here.
