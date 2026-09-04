From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimagereader-qt: drop qt6Packages.callPackage
Date: Fri, 04 Sep 2026 05:13:49 +0000
Message-ID: <557811.c5536026721@nixpkgs.nixlore.dev>
In-Reply-To: <557811@nixpkgs.nixlore.dev>
References: <557811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557811#issuecomment-5536026721
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so. This is merely a step towards #180841, as the fewer Qt `callPackage` there are, the fewer implicit Qt `mkDerivation` we can have.

Two years ago, #180841 was [not sprintable](https://github.com/NixOS/nixpkgs/issues/180841#issuecomment-2423659515) as there were massive use of Qt `callPackage`. However, more than 91% of them have been eliminated over the last two years. Today, `qt6Packages.callPackage` is used almost exclusively in OBS derivations.
