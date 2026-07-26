From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: add pyprojectVersionPatchHook
Date: Sun, 26 Jul 2026 16:29:19 +0000
Message-ID: <545442.c5084362468@nixpkgs.nixlore.dev>
In-Reply-To: <545442@nixpkgs.nixlore.dev>
References: <545442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545442#issuecomment-5084362468
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @samestep thanks for that. I especially appreciate that it uncovers package variants that may be overlooked.

Glad it was helpful!

> Its Darwin results are a false negative as the sandbox should be set to false (as Hydra does).

I don't quite follow; could you elaborate on what you mean by this? I'd assume "false negative" means "build passes when it shouldn't" which I'm guessing would refer to the fact that `python314Packages.tinygrad` succeeded for me but failed for you; but my `aarch64-darwin` VM does not use sandboxing for builds. Or did you mean that the reason you got a test failure on that package is because _you_ have sandboxing enabled on your end? Or did you mean something else?
