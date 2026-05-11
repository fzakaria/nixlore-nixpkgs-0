From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapina-cli: Init at 0.11.0
Date: Mon, 11 May 2026 15:31:11 +0000
Message-ID: <512111.r4265047047@nixpkgs.nixlore.dev>
In-Reply-To: <512111@nixpkgs.nixlore.dev>
References: <512111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512111#pullrequestreview-4265047047
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs! Thanks for working on this.

Your code looks good, but your commits are in the wrong order. The commit adding you as a maintainer must come first; otherwise the package commit would fail to evaluate individually.
