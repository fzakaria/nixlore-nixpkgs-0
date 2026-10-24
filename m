From: "ActuallyRuben" <ActuallyRuben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hydra: hydra-init fails to start
Date: Sat, 24 Oct 2026 12:02:24 +0000
Message-ID: <578276.c6383961059@nixpkgs.nixlore.dev>
In-Reply-To: <578276@nixpkgs.nixlore.dev>
References: <578276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578276#issuecomment-6383961059
X-GitHub-Login: ActuallyRuben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I missed PR #539756 on the master branch reverting #512629. I think the placement of the double-dash `--` is still wrong here, and should come before the command.
