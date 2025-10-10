From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Fri, 10 Oct 2025 08:05:39 +0000
Message-ID: <441728.c3388755523@nixpkgs.nixlore.dev>
In-Reply-To: <441728@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#issuecomment-3388755523
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

I confirm that running the test would require fetching the model from hugging-face which will not be trivial, and added this as a comment in the test.

I pushed a change that should mark the .gpuCheck attribute as broken. It works on my system, but please confirm that the syntax is correct.
