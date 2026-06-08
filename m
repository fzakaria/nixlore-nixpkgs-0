From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "systemd: drop 0001-Start-device-units-for-uninitialised-encrypted-devic.patch"
Date: Mon, 08 Jun 2026 21:37:56 +0000
Message-ID: <525118.c4653777038@nixpkgs.nixlore.dev>
In-Reply-To: <525118@nixpkgs.nixlore.dev>
References: <525118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525118#issuecomment-4653777038
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that makes sense. The above is more a temporary workaround. 

Regarding putting the key in an actual file on a file system, I'm a bit scared of the migration. @ipetkov how did you safely get to the new state from the old?

Using same passphrase everywhere seems relatively simple in comparison.
