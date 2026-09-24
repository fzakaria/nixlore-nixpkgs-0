From: "M-Schwab" <M-Schwab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 0.4.1 -> 0.5.0
Date: Thu, 24 Sep 2026 20:29:53 +0000
Message-ID: <566353.c5821744073@nixpkgs.nixlore.dev>
In-Reply-To: <566353@nixpkgs.nixlore.dev>
References: <566353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566353#issuecomment-5821744073
X-GitHub-Login: M-Schwab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Observation) I'm always a bit puzzled why anyone would use an agent to reconstruct what seems to be a verbatim output from the update script (or why the agent couldn't just run the script itself). If only we had a `AGENTS.md` in the tree!.. :D

It is pretty inefficient I'll admit.  It's mostly b/c I have it check for updates on my personal flake randomly, and I was pretty lazy in setting it up (I didn't tell it explicitly an update script exists).

Since the end product I get is the same, and the workflow is push atm, I haven't really gotten around to fixing it.  Though I really should.
