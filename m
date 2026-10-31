From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcap: use new upstream source
Date: Sat, 31 Oct 2026 11:57:35 +0000
Message-ID: <581377.c6543059180@nixpkgs.nixlore.dev>
In-Reply-To: <581377@nixpkgs.nixlore.dev>
References: <581377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581377#issuecomment-6543059180
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pointing the existing updateScript at the new upstream repository should work: the tags there are in the format the update script expects (...except one older release with what looks like a mispaste or script error in its tag, `2.1.49^{}`).

Ready for review, hopefully for real this time...
