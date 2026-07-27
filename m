From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: migrate overseerr to seerr
Date: Mon, 27 Jul 2026 14:17:05 +0000
Message-ID: <450096.c5092479098@nixpkgs.nixlore.dev>
In-Reply-To: <450096@nixpkgs.nixlore.dev>
References: <450096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450096#issuecomment-5092479098
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The "Seerr" project will provide a migration script to convert an existing SQLite "Overseerr" instance to "Seerr", making **the replacement in the Nix configuration a drop-in replacement. The migration will automatically launch when the application starts, if the instance comes from "Overseerr".**

@M0NsTeRRR @pyrox0 this is a dangerous and incorrect statement. The replacement in the Nix configuration is not drop-in at all: performing it gives you an unconfigured Seerr instance presenting the setup page. To be fair, I should've given this claim more critical thought - the old DB is still at the old location and the module doesn't move the files.

Context: I ended up here looking for the migration procedure, saw that claim in the PR body, and went ahead and replaced the module, hoping for a drop-in replacement.
