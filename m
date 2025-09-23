From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Tue, 23 Sep 2025 13:33:40 +0000
Message-ID: <441728.c3324047158@nixpkgs.nixlore.dev>
In-Reply-To: <441728@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#issuecomment-3324047158
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @SomeoneSerge for your review and explanations! 

I squashed the changes, however I needed to add a `revert` commit on `xformers` due to the bug I describe here: https://github.com/NixOS/nixpkgs/issues/445513 in order to build the dependencies for the test.
