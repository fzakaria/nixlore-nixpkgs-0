From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scalafmt: rework update script, misc cleanups
Date: Sun, 16 Aug 2026 08:47:15 +0000
Message-ID: <552790.c5306601383@nixpkgs.nixlore.dev>
In-Reply-To: <552790@nixpkgs.nixlore.dev>
References: <552790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552790#issuecomment-5306601383
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, all three addressed:

- took your `--show-error` suggestion as-is;
- you're right about the redundancy — dropped the `installCheckPhase` in favour of the `passthru.tests.version` (retitled that commit accordingly);
- trimmed the update-script comments.

Drafted with assistance from Claude Code (Claude Fable 5), per the automation/AI policy.
