From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] several: unify electron-builder logic
Date: Mon, 25 May 2026 16:17:45 +0000
Message-ID: <524070.c4535657811@nixpkgs.nixlore.dev>
In-Reply-To: <524070@nixpkgs.nixlore.dev>
References: <524070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524070#issuecomment-4535657811
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO, there should not be so many diverging solutions to the same problem.
Having it be the same opens the gates to abstracting it away in the future via hooks or helper scripts.

The solution I used here works in all cases, even if electron-fuses is being used, which requires the dist directory to be writable even on Linux.

(I'm a maintainer of the electron package btw.)

Also, this is just easier to maintain.
