From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: add pyprojectVersionPatchHook
Date: Sun, 26 Jul 2026 16:24:35 +0000
Message-ID: <545442.c5084344333@nixpkgs.nixlore.dev>
In-Reply-To: <545442@nixpkgs.nixlore.dev>
References: <545442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545442#issuecomment-5084344333
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samestep thanks for that. I especially appreciate that it uncovers package variants that may be overlooked. 

Its Darwin results are a false negative as the sandbox should be set to false (as Hydra does).
