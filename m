From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"switch-to-configuration-ng:_wait_for_Na?= =?utf-8?q?meOwnerChanged_after_s=E2=80=A6?=
Date: Tue, 30 Sep 2025 16:39:07 +0000
Message-ID: <447487.c3352995533@nixpkgs.nixlore.dev>
In-Reply-To: <447487@nixpkgs.nixlore.dev>
References: <447487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447487#issuecomment-3352995533
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might still be a good idea to increase the timeout for the Reexecute method call to fix the original error, but at least let's revert the PR.

This sounds fair to me, the timeout shouldn't slow down stc-ng, it just allows for more work to be done on the systemd side, at least in this failure mode of having many mount units. Does that sound right?
