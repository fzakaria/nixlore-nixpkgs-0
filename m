From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: styluslabs-write-bin: remove/deprecate in favor of styluslabs-write
Date: Tue, 26 Aug 2025 10:15:51 +0000
Message-ID: <437075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437075
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as the title says. ~~Is there a reason for keeping the bin package?~~ Actually, I found that the built-from-source package has a bug that the binary package does not have: I cannot seem to use the mouse scroll wheel.

See https://github.com/styluslabs/Write/issues/5#issuecomment-2611685472:

> The git rev for any build is available in Preferences -> About. If there is some concern about the old binary version, it should just be removed in favor of the newer build from source.

> That's probably fair. We have both in Nixpkgs right now but, given that the from-source port works just fine, we can probably just drop the binary package.
> 
> Thanks for open sourcing btw :)

@oyren @lukts30 @Atemu

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437075
