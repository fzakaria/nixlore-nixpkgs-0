From: "d-r-a-b" <d-r-a-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] command-not-found: don't require lib.mkForce to set dbPath
Date: Wed, 06 May 2026 18:12:36 +0000
Message-ID: <517324.c4390750164@nixpkgs.nixlore.dev>
In-Reply-To: <517324@nixpkgs.nixlore.dev>
References: <517324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517324#issuecomment-4390750164
X-GitHub-Login: d-r-a-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! Really appreciate you looking at this.

You have suggested

> `nixos/command-not-found: <message>`

The commit history for this file (https://github.com/d-r-a-b/PR_fork_nixpkgs/commits/af81ba32fad97db0d16d2b78664da9d0fad5a200/nixos/modules/programs/command-not-found/command-not-found.nix) seem to have 2 different commit prefixes:

- `command-not-found: <commit msg>`
- `nixos/programs/command-not-found: <commit msg>`

Neither of these match your suggestion. Having read the docs you linked, I agree that your version seems more in line, but it doesn't seem to have been ever used for this module, so I'm a bit confused about the "right" way. Do I follow previous convention or documentation?
