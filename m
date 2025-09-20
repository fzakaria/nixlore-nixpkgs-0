From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: Fix passthru.updateScripts of NGI-maintained derivations
Date: Sat, 20 Sep 2025 21:35:07 +0000
Message-ID: <444745.c3315276315@nixpkgs.nixlore.dev>
In-Reply-To: <444745@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745#issuecomment-3315276315
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems like a lot of duplicate code/update scripts. Could they be consolidated/shared across each other? maybe a `npmUpdateScript`?

Agree that copy-pasting code sucks, agree that this should ideally be consolidated somewhere and just made reusable, prolly with options and stuff - some derivations need to update a generated lockfile, some don't.

But right at this time, I *genuinely* do not have the time nor energy to push for something ecosystem-wide like that again…
