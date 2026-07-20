From: "rubdos" <rubdos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisperfish: init at 0-unstable-2027-07-17
Date: Mon, 20 Jul 2026 11:39:13 +0000
Message-ID: <511123.c5021811459@nixpkgs.nixlore.dev>
In-Reply-To: <511123@nixpkgs.nixlore.dev>
References: <511123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511123#issuecomment-5021811459
X-GitHub-Login: rubdos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. Hence, my question 

> Kinda impressive that you caught this a week into its existence. What's the case to have it nix'ed up?

two months ago. The branch removes the hard dependency on Sailfish OS, such that someone now may contribute another QML based graphical interface. Note that this whole thing was vibe-refactored, and that I've only started testing this yesterday.

I am not personally invested in any other GUIs for Whisperfish, and I have yet to see someone push through to actually build one for e.g. UT or Kirigami or so.
