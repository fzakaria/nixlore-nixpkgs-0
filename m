From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Tue, 29 Sep 2026 01:42:40 +0000
Message-ID: <567960.c5882032307@nixpkgs.nixlore.dev>
In-Reply-To: <567960@nixpkgs.nixlore.dev>
References: <567960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567960#issuecomment-5882032307
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No blockers for Darwin. @emilazy did the x86_64-darwin removal, which was the big change. It would have been nice if I could have switched Darwin to LLD, but that’s moving to 27.05 most likely.

It’s not on the language ecosystem list, but there are no blockers for Swift. Swift 6.2.4 landed this staging-next cycle. Swift 6.3.3 should land in the next one. Swift 6.4.0 could land in place of 6.3.3 or should land in the one after that.
* The major breaking changes for Swift are in 6.2.4, which should be landing in unstable soon.
* There will be a minor breaking change in 6.4.0 to the layout of the stdlib on Darwin.

If 6.4.0 looks like it will land after the breaking change freeze, I’ll follow up with the release team. It would be good for the stable release to have Swift 6.4.0 after being stuck on an old version for so long.
