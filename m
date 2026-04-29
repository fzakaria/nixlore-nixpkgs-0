From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: font selection menu in krita text tool menu not working
Date: Wed, 29 Apr 2026 12:09:32 +0000
Message-ID: <513984.c4343517203@nixpkgs.nixlore.dev>
In-Reply-To: <513984@nixpkgs.nixlore.dev>
References: <513984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513984#issuecomment-4343517203
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sifmelcara My laptop literally does not have enough memory to rebuild krita in its entirety

I think I was able to add my python stuff because it did not trigger a full recompilation of krita and mainly dealt with the installPhase

I think you would have to push a PR updating krita to this git commit or I would have to wait for 6.1 to release in order to see if the bug will be resolved by that upstream font slection fix
