From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: 9.13.0 -> 9.22.0
Date: Mon, 11 May 2026 15:57:10 +0000
Message-ID: <517764.r4265244914@nixpkgs.nixlore.dev>
In-Reply-To: <517764@nixpkgs.nixlore.dev>
References: <517764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517764#pullrequestreview-4265244914
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We can’t do the upgrade across the board because it doesn’t support pre-Thor Jetson :(

You’ll need to keep the old one and condition the version to use based on whether pre-Thor capabilities are requested (I believe I did something similar for TensorRT elsewhere in the file).
