From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: 4.3.2 -> 4.4.10
Date: Wed, 26 Nov 2025 05:31:56 +0000
Message-ID: <464235.r3508859512@nixpkgs.nixlore.dev>
In-Reply-To: <464235@nixpkgs.nixlore.dev>
References: <464235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464235#pullrequestreview-3508859512
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you! I tested briefly and did not notice any regressions.

I noticed that clicking the examples shown in the "Welcome to Processing 4" dialog do not load, Processing looks for them in e.g. `/nix/store/gip9g7ydfpjy3saxmwvfmfm5v2dzcycb-processing-4.4.10/share/processing/modes/java/examples/Demos/Graphics/RotatingArcs/RotatingArcs.pde` and doesn't find anything there. But this issue was already present.

This isn't a regression either, but please consider cherry-picking this patch: https://github.com/evan-goode/nixpkgs/commit/11d7cd3b47fc6fde8b63fcee1a3aa00dc13f83dd. It fixed a crash for me when opening the Open file dialog.

Reviewed-by: evan-goode <evan-goode@users.noreply.github.com>
