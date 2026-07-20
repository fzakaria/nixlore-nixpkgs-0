From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codechecker: 6.28.0 -> 6.29.1
Date: Mon, 20 Jul 2026 12:18:47 +0000
Message-ID: <542462.c5022139050@nixpkgs.nixlore.dev>
In-Reply-To: <542462@nixpkgs.nixlore.dev>
References: <542462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542462#issuecomment-5022139050
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Version 6.28.2 crashes for unknown reason when running as a server.

Is this just a problem here, or has upstream also reproduced this? I skimmed through their issues back until the beginning of the year and didn't see anything. Can you try to capture some logs with high verbosity? (https://codechecker.readthedocs.io/en/latest/logging/)
