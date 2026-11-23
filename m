From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/phpfpm: more aggressive hardening
Date: Mon, 23 Nov 2026 04:06:02 +0000
Message-ID: <591856.r6016436678@nixpkgs.nixlore.dev>
In-Reply-To: <591856@nixpkgs.nixlore.dev>
References: <591856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591856#pullrequestreview-6016436678
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> ❌ 4 packages failed to build:
> 
> * limesurvey.tests.limesurvey
> * moodle.tests.moodle
> * part-db.tests.part-db
> * strichliste.tests.strichliste

At least limesurvey, part-db, and strichliste fail due to this change. I didn't look closely at the moodle logs.
