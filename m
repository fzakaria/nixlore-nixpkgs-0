From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whisperx: 3.7.4 -> 3.7.6, mark as broken
Date: Sun, 08 Feb 2026 22:54:45 +0000
Message-ID: <488513.c3868495473@nixpkgs.nixlore.dev>
In-Reply-To: <488513@nixpkgs.nixlore.dev>
References: <488513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488513#issuecomment-3868495473
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR can be backported because `release-25.11` has `pyannote-audio` at 4.0.1, and `whisperx` at 3.7.4, so the breakage occurred over there as well.
