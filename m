From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs: built without Unicode 17 support
Date: Tue, 30 Jun 2026 21:41:19 +0000
Message-ID: <520492.c4848140927@nixpkgs.nixlore.dev>
In-Reply-To: <520492@nixpkgs.nixlore.dev>
References: <520492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520492#issuecomment-4848140927
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No objections to switching to icu_78 on 26.05 for nodejs* only if [#520553](https://github.com/NixOS/nixpkgs/pull/520553) is not backportable

FWIW this broke onlyoffice (#536824). Now you could argue onlyoffice is abusing the nodejs v8 build, so I'm not really complaining, but it does show generally it's nice to stick to a clear default across nixpkgs.

This can be closed since https://github.com/NixOS/nixpkgs/pull/525241 was merged, right?
