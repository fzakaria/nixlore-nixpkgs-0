From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foundry: fix build due to gcc15
Date: Fri, 02 Jan 2026 02:46:51 +0000
Message-ID: <475907.r3622152520@nixpkgs.nixlore.dev>
In-Reply-To: <475907@nixpkgs.nixlore.dev>
References: <475907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475907#pullrequestreview-3622152520
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ahh yep, this makes sense to me! I think `solc` might be leftover from originally getting this working.

The behaviour where `foundry` lazily downloads solc versions is a bit frustrating for nix use, but I think we added some way to pin the its solc version list and provide them directly... I don't quite remember.

Anyway, LGTM!

Reviewed-by: mitchmindtree <mitchmindtree@users.noreply.github.com>
