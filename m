From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vship: init at 4.0.2
Date: Sun, 21 Dec 2025 16:41:54 +0000
Message-ID: <472730.c3679081793@nixpkgs.nixlore.dev>
In-Reply-To: <472730@nixpkgs.nixlore.dev>
References: <472730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472730#issuecomment-3679081793
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of introducing a new package set,  probably two packages `vshipCuda` and `vshipROCm`, just like variants of `git` (`git`, `gitMinimal`, `gitFull`, etc), may work as expected?

To be honest, I'm not sure what the current best practice is. These are my own perspective. Maybe we can let someone more experienced decide on how this issue should be resolved?
