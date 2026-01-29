From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnunet: 0.25.2 -> 0.26.2; taler: 1.0 -> 1.3
Date: Thu, 29 Jan 2026 07:23:28 +0000
Message-ID: <484551.c3815935066@nixpkgs.nixlore.dev>
In-Reply-To: <484551@nixpkgs.nixlore.dev>
References: <484551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484551#issuecomment-3815935066
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 1 package failed to build:
> 
>     * libeufin

Fails with ["Could not connect to the gradle daemon"](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/21468053280/job/61834270019#step:6:6657). I'm personally fine with merging this and fixing the Darwin issue in a followup.
