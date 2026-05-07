From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: font selection menu in krita text tool menu not working
Date: Thu, 07 May 2026 09:13:49 +0000
Message-ID: <513984.c4395776567@nixpkgs.nixlore.dev>
In-Reply-To: <513984@nixpkgs.nixlore.dev>
References: <513984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513984#issuecomment-4395776567
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If Krita 6 isn't meant for general use yet, the update should be reverted before NixOS 26.05 branch-off (and possibly moved to a separate `krita_6` package)

Edit: I missed the issue being the drop of KDE framework 5. That is... unfortunate
