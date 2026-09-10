From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: prefer upstream executable name
Date: Thu, 10 Sep 2026 00:04:07 +0000
Message-ID: <561757.c5610510382@nixpkgs.nixlore.dev>
In-Reply-To: <561757@nixpkgs.nixlore.dev>
References: <561757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561757#issuecomment-5610510382
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think my preference would be to prefer the upstream `tauonmb` name, honestly.

That would likely mean replacing the `mv` command with an `ln -s`, and changing `meta.mainProgram`.
If you want to do that instead in this PR, feel free, or I can do it in another PR.

Thanks for the contribution :)
