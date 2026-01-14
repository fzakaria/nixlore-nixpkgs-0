From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: fix fallback to default X11 cursor
Date: Wed, 14 Jan 2026 11:19:36 +0000
Message-ID: <479767.c3749081442@nixpkgs.nixlore.dev>
In-Reply-To: <479767@nixpkgs.nixlore.dev>
References: <479767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479767#issuecomment-3749081442
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't test locally at the moment, but note that **this PR can't be built with nixpkgs-review-gha.**

The build takes multiple hours and then fails with the runner losing communication, probably going OOM.

I don't know if this is a GitHub issue or something caused by this PR, I haven't experienced it yet with building the JetBrains IDEs

https://github.com/theCapypara/nixpkgs-review-gha/actions/runs/20972181982
