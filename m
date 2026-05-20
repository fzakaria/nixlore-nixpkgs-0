From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: dealing with PyQt6 6.11
Date: Wed, 20 May 2026 09:30:02 +0000
Message-ID: <522183.c4496754529@nixpkgs.nixlore.dev>
In-Reply-To: <522183@nixpkgs.nixlore.dev>
References: <522183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522183#issuecomment-4496754529
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyqt SIP ABI 13.8 update is already in upstream (but not part of 6.0.1) https://invent.kde.org/graphics/krita/-/commit/30182dbfe789c9b44e5762978bf9ebb22c4f72b6

Do you know what in staging-next broke it? Is it pyqt 6.11? The merge request you linked to is for qt 6.11 update, might be unrelated to pyqt. Let me try build krita with their latest git master and see if it work
