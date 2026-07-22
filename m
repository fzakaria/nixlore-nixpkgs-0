From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/borgbackup: long-running backups time out, leaving the repo in a bad state
Date: Wed, 22 Jul 2026 01:48:19 +0000
Message-ID: <544395.c5040912871@nixpkgs.nixlore.dev>
In-Reply-To: <544395@nixpkgs.nixlore.dev>
References: <544395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544395#issuecomment-5040912871
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemd limits the time a default-type service takes, cutting it off at 1 minute by killing the process.

That's certainly not true. My backups also take longer than a minute.
Are you basing this on documentation?
