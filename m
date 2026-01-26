From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_nvcc: patch math_functions.h signatures
Date: Mon, 26 Jan 2026 23:31:19 +0000
Message-ID: <484031.c3802263941@nixpkgs.nixlore.dev>
In-Reply-To: <484031@nixpkgs.nixlore.dev>
References: <484031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484031#issuecomment-3802263941
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a followup, do we need to worry about backporting these changes? I remember GLIBC was bumped to fix several vulnerabilities -- not sure if patches or the version bump would be backported.

Seems like `python3Packages.bitsandbytes` builds fine on `release-25.11` with `cudaSupport`.
This is expected as `glibc` is still at `2.40-66` there.
