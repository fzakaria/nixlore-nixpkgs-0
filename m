From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 26 Oct 2026 22:07:57 +0000
Message-ID: <567960.c6428480542@nixpkgs.nixlore.dev>
In-Reply-To: <567960@nixpkgs.nixlore.dev>
References: <567960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567960#issuecomment-6428480542
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to get in:

- https://github.com/NixOS/nixpkgs/pull/528088

And after which:

- https://github.com/NixOS/nixpkgs/pull/533069

Which also don't really break anything in Nixpkgs, but make it `qt6Packages` & `kdePackages` be defined much more correctly. They went kind of stale because I wanted to make `@Artturin` take a look at the changes because they sort of revert something they did in the past. These changes were meant for cross compilation but I checked and cross compilation should still be correct with my changes, so I'm not worried.
