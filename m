From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nitter: Failed to set up credentials: Protocol error
Date: Thu, 04 Dec 2025 01:32:43 +0000
Message-ID: <467660.c3609555994@nixpkgs.nixlore.dev>
In-Reply-To: <467660@nixpkgs.nixlore.dev>
References: <467660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467660#issuecomment-3609555994
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use https://github.com/zedeus/nitter/wiki/Creating-session-tokens and then put it in `/var/lib/nitter/sessions.jsonl` (the default value of `services.nitter.sessionsFile`).
