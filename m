From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_40: init at 40.0.0
Date: Mon, 26 Jan 2026 00:01:57 +0000
Message-ID: <482336.c3797428404@nixpkgs.nixlore.dev>
In-Reply-To: <482336@nixpkgs.nixlore.dev>
References: <482336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482336#issuecomment-3797428404
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk, as I have previously recommended, could we not just unlock the electron version pin, and let it use whatever is the default electron version?
As you saw from https://github.com/electron/fiddle/pull/1798 there was only a version bump, nothing else had to change.
I think electron is stable enough nowadays to not have to worry about matching the electron version used by upstream.
