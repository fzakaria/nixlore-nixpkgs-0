From: "beckend" <beckend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: subcommand eval - option impure-derivations is ignored
Date: Thu, 29 Jan 2026 17:00:42 +0000
Message-ID: <485071.c3818993256@nixpkgs.nixlore.dev>
In-Reply-To: <485071@nixpkgs.nixlore.dev>
References: <485071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485071#issuecomment-3818993256
X-GitHub-Login: beckend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I remove
` __impure = true;`
then it executes
