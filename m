From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: fix build for structuredAttrs
Date: Tue, 03 Feb 2026 13:09:14 +0000
Message-ID: <485586.c3841222410@nixpkgs.nixlore.dev>
In-Reply-To: <485586@nixpkgs.nixlore.dev>
References: <485586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485586#issuecomment-3841222410
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I guess it is indeed not designed for that. I assumed you could use `lib.cli.toCommandLineGNU { } { prefix = "PATH : ${lib.makeBinPath binPath}"; }` but I guess not.
