From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] models-dev: 0-unstable-2025-11-20 -> 0-unstable-2025-11-26
Date: Wed, 26 Nov 2025 12:24:41 +0000
Message-ID: <465230.c3581081785@nixpkgs.nixlore.dev>
In-Reply-To: <465230@nixpkgs.nixlore.dev>
References: <465230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465230#issuecomment-3581081785
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage I have a weird issue: `fetchFromGitHub` returns different hashes for `linux` (`sha256-YRxLYCCBvl8CXsjv21EgPtzqHEKNsZ4fDJFvvYsUaCI=`) and `darwin` (`sha256-wX4t10MtGX1qbUxNVau1nvu5qvnmmYNnUihLoe6RiM0=`) for the same revision (see https://github.com/delafthi/nixpkgs-review-gha/actions/runs/19702394805/job/56441567178). What could be the issue here?

If I remember correctly, this happens because one of the two platform is case-sensitive... I think that you would have to do some cleanup of the source in `fetchFromGitHub` to clear the impurities.
