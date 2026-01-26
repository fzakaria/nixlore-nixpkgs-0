From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.1.88 -> 0.1.90
Date: Mon, 26 Jan 2026 21:02:00 +0000
Message-ID: <484148.c3801738636@nixpkgs.nixlore.dev>
In-Reply-To: <484148@nixpkgs.nixlore.dev>
References: <484148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484148#issuecomment-3801738636
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building for darwin takes a really long time (with very little cpu use) - this was definitely not the case a few releases ago.

From my limited rust know how, it seems like rustc is spending a really long time optimizing (about 30 minutes on my machine), without much parallelization going on. Is this a bug in the code? Or just normal expected behavior for rustc now and again?
