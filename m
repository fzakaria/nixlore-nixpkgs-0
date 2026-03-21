From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio: 2.1.0 -> 3.0.0
Date: Sat, 21 Mar 2026 22:20:19 +0000
Message-ID: <493891.c4104621275@nixpkgs.nixlore.dev>
In-Reply-To: <493891@nixpkgs.nixlore.dev>
References: <493891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493891#issuecomment-4104621275
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wealthfolio 3.x introduces [Wealthfolio Connect](https://wealthfolio.app/connect/), which isn't enabled out of the box on this build.

Here's an example how I enable it: https://github.com/workflow/dotfiles/commit/dbf3e7aa03366d1bbd8118ac325b99ccef5069c7

Note that this is an optional feature, with the above changes the build supports it, but you don't have to actually enable it in-app.
