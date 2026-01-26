From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_nvcc: patch math_functions.h signatures
Date: Mon, 26 Jan 2026 20:53:40 +0000
Message-ID: <484031.c3801705153@nixpkgs.nixlore.dev>
In-Reply-To: <484031@nixpkgs.nixlore.dev>
References: <484031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484031#issuecomment-3801705153
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a followup, do we need to worry about backporting these changes? I remember GLIBC was bumped to fix several vulnerabilities -- not sure if patches or the version bump would be backported.
