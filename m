From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wgpu-py: 0.31.0 -> 0.31.1, python3Packages.rendercanvas: 2.5.2 -> 2.6.3
Date: Mon, 29 Jun 2026 22:06:05 +0000
Message-ID: <536378.c4837643574@nixpkgs.nixlore.dev>
In-Reply-To: <536378@nixpkgs.nixlore.dev>
References: <536378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536378#issuecomment-4837643574
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The example fails to start on Linux:

Surprising, considering I can't reproduce on Darwin on the latest commit, but the error message clearly shows a mismatch in expected cython versions. Did the newest commit help?
