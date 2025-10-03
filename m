From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: 0.10.1.1 -> 0.10.2
Date: Fri, 03 Oct 2025 11:27:33 +0000
Message-ID: <447722.c3365339012@nixpkgs.nixlore.dev>
In-Reply-To: <447722@nixpkgs.nixlore.dev>
References: <447722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447722#issuecomment-3365339012
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blake3-py 1.0.7 basically only updates dependencies, so I didn't expect it to break anything.
The rebuild report in #447672 shows that the version of vllm that was in Nixpkgs at the time worked with Python 3.12 and blake3-py 1.0.7. Am I seeing that correctly? That would mean that the update to blake3-py combined with the update to vllm somehow break compatibility with Python 3.12.

If Python 3.12 support for vllm is not important then I also think Option 2 (marking broken) is the better option til we figure out what the root cause is. Please file an issue with vllm, perhaps its authors have more insight.
