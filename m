From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: add pyprojectVersionPatchHook
Date: Sun, 26 Jul 2026 16:37:39 +0000
Message-ID: <545442.c5084394732@nixpkgs.nixlore.dev>
In-Reply-To: <545442@nixpkgs.nixlore.dev>
References: <545442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545442#issuecomment-5084394732
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't quite follow; could you elaborate on what you mean by this? I'd assume "false negative" means "build passes when it shouldn't" which I'm guessing would refer to the fact that `python314Packages.tinygrad` succeeded for me but failed for you; 

It means that I misread the symbols. "❌ → ✅ · 2 packages" doesn't make a lot of sense if you don't notice the tiny arrow.

The odd thing is that `python314Packages.tinygrad` worked for you but failed for me seemingly due to numeric precision differences. I wonder what `npb` is doing differently?

P.S. If `npb` is your program, I'd align the icons with what `nixpkgs-review` uses and annotate with "(dependency $name failed)' etc.
