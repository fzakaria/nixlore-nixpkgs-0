From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrkflw: 0.7.3 -> 0.8.0
Date: Wed, 22 Apr 2026 22:25:21 +0000
Message-ID: <512536.c4300335383@nixpkgs.nixlore.dev>
In-Reply-To: <512536@nixpkgs.nixlore.dev>
References: <512536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512536#issuecomment-4300335383
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why it's only failing on the [`wiremock-rs`](https://github.com/LukeMathWalker/wiremock-rs) test. It succeeded on the Linux build, so it's probably not a Nix sandboxing issue.

Is this a GitHub Actions-specific issue? Or maybe a macOS-specific issue?
