From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: run smaller jobs on ubuntu-slim
Date: Mon, 24 Nov 2025 17:40:00 +0000
Message-ID: <464633.c3571981519@nixpkgs.nixlore.dev>
In-Reply-To: <464633@nixpkgs.nixlore.dev>
References: <464633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464633#issuecomment-3571981519
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

treefmt fails because actionlint isn't the latest, yet, and doesn't accept `ubuntu-slim`. The other jobs fail because.. I can't tell, yet.

Added TODOs for both, but we'll need to wait for the unstable channel to advance and then bump the pin.
