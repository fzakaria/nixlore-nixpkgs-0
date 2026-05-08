From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell: crash when activating Signal Desktop from app indicator
Date: Fri, 08 May 2026 15:06:25 +0000
Message-ID: <517307.c4407476572@nixpkgs.nixlore.dev>
In-Reply-To: <517307@nixpkgs.nixlore.dev>
References: <517307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517307#issuecomment-4407476572
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that regardless of the weird things signal is doing it shouldn't crash the gnome-shell so the bug is probably somewhere on their side.

If this started happening recently you could try using `signal-desktop-bin` which is on slightly older version to see if this is really caused by a signal update.
