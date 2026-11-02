From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tmp: add setting `boot.tmp.perUser`
Date: Mon, 02 Nov 2026 09:12:54 +0000
Message-ID: <572933.c6573351050@nixpkgs.nixlore.dev>
In-Reply-To: <572933@nixpkgs.nixlore.dev>
References: <572933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572933#issuecomment-6573351050
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been using this since some time without issues. There are some programs that still write to /tmp, but I think that's an issue on the program not respecting $TMP or $TMPDIR.
