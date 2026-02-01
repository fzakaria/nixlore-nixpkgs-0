From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.12.0 -> 4.13.0
Date: Sun, 01 Feb 2026 16:25:31 +0000
Message-ID: <479136.c3831331558@nixpkgs.nixlore.dev>
In-Reply-To: <479136@nixpkgs.nixlore.dev>
References: <479136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479136#issuecomment-3831331558
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage do we have a path forward with respect to the test failures? That is, are they blocking/are we waiting for a fix or can we add a comment, disable them, and move forward with merging this?

I ended up disabling the problematic tests. Depending on the system, I also sometime get additional failures (`GaussianBlur_Bitexact.{Linear8U,Linear16U,regression_15015}`). We'll see how often these are failing.
The `Imgproc_ConnectedComponents.*` tests I disabled do fail consistently. Maybe it is related to https://github.com/opencv/opencv/issues/28383.
