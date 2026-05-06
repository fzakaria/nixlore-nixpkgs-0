From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sabnzbd: 4.5.5 -> 5.0.1
Date: Wed, 06 May 2026 17:04:25 +0000
Message-ID: <516601.c4390312853@nixpkgs.nixlore.dev>
In-Reply-To: <516601@nixpkgs.nixlore.dev>
References: <516601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516601#issuecomment-4390312853
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a log of the failure, no. https://r.ryantm.com/log/sabnzbd/2026-05-04.log

You can run the tests with `NIXPKGS_ALLOW_UNFREE=1 nix-build -A sabnzbd.tests`. It's possible the unfree rar license is causing the failure.

Tests built fine for me on x86_64-linux.
