From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: restore libudev support for 2.4
Date: Thu, 12 Nov 2026 20:15:46 +0000
Message-ID: <587323.c6834816509@nixpkgs.nixlore.dev>
In-Reply-To: <587323@nixpkgs.nixlore.dev>
References: <587323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587323#issuecomment-6834816509
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not want to revisit this before 26.11 branch off.

Furthermore, we don't apply patches to stable zfs releases. Upstream is the source of truth here and does a level of validation that we rely on. Applying custom patches takes us out of that path. You'll have to wait on them to hit a stable release.
