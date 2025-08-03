From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extension-update: Fix usage of experimental Nix features
Date: Sun, 03 Aug 2025 11:08:00 +0000
Message-ID: <427027.c3148345701@nixpkgs.nixlore.dev>
In-Reply-To: <427027@nixpkgs.nixlore.dev>
References: <427027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427027#issuecomment-3148345701
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given the existing approach, I think that ensuring that that the updateScript actually works for all configurations is desirable.

I agree. Though I'm not a fan of changes like this being necessary everywhere these features get used - I think a `nix` package that has these blanket-enabled for situations like this could be nice *if* we have to use these features. But the bigger issue is prolly a lack of guidance on if we should even be using them in Nixpkgs in the first place, how to make sure that everyone can run these, etc… But it is what it is.

> (Re the "attribute 'system' in selection path 'system' not found": "system" is an alias, do you happen to have those disabled? Definitely agree with the change though.)

Yep, I have aliases disabled because we don't allow their use in package expressions.
