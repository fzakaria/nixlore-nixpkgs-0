From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: fails to start because of vectorchord version mismatch
Date: Mon, 16 Mar 2026 16:32:28 +0000
Message-ID: <500029.c4068999375@nixpkgs.nixlore.dev>
In-Reply-To: <500029@nixpkgs.nixlore.dev>
References: <500029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500029#issuecomment-4068999375
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does deploy-rs do automatic rollbacks if something goes wrong?

Yes, that's what happened. Since the new update needed to restart the firewall service it failed making the update rollback.

Since I didn't catch that happen while deploying I just saw that immich was failing.

Just forcing a new deployment disabling autorollback fixed the issue.

Sorry for opening an issue cause of an user error.
