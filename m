From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-scatter: init at 2.1.2
Date: Thu, 23 Oct 2025 17:04:41 +0000
Message-ID: <426378.c3438134924@nixpkgs.nixlore.dev>
In-Reply-To: <426378@nixpkgs.nixlore.dev>
References: <426378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426378#issuecomment-3438134924
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker I've switched to `cudaMajorMinorVersion`. As for CUDA joining - it seems to be non-trivial to avoid. The build system can't find any libraries otherwise (if we just add the libraries to `buildInputs`), and just naively passing them as compiler flags doesn't help either.

There are a couple other packages which have the same approach: https://github.com/search?type=code&q=org%3ANixOS+repo%3ANixOS%2Fnixpkgs+%22cuda-redist+%3D%22

Do you consider it completely unacceptable?
