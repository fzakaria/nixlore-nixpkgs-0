From: "georgkrause" <georgkrause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tine-outliner: init at 0.9.2
Date: Tue, 03 Nov 2026 07:46:11 +0000
Message-ID: <581800.c6598208644@nixpkgs.nixlore.dev>
In-Reply-To: <581800@nixpkgs.nixlore.dev>
References: <581800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581800#issuecomment-6598208644
X-GitHub-Login: georgkrause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think more work needs to be done to stop the app from trying to auto-update

Indeed. I already filed this to the tine developer and the next release will have a toggle to disable that feature. We could patch tine to avoid calling home, however then the UI shows an error and I was considering this more confusing than the current state where tine reports there is an update but you cannot run it. Its probably already known to users of nix and fine until the next release.
