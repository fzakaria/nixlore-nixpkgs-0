From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: default to 13
Date: Sat, 03 Jan 2026 04:05:26 +0000
Message-ID: <476431.c3706673427@nixpkgs.nixlore.dev>
In-Reply-To: <476431@nixpkgs.nixlore.dev>
References: <476431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476431#issuecomment-3706673427
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a number of packages which need to be updated before we can make CUDA 13 the default.

At the least, this includes OpenCV (#479136).
