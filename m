From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-26.05 iteration 7 - 2026-09-12
Date: Wed, 16 Sep 2026 10:26:49 +0000
Message-ID: <563094.c5695977607@nixpkgs.nixlore.dev>
In-Reply-To: <563094@nixpkgs.nixlore.dev>
References: <563094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563094#issuecomment-5695977607
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  `qtcreator` fails
>   https://hydra.nixos.org/build/345869345/step/2/log/tail
>   maintainers: @wineee @mourogurt

The upstream has fixed the issue https://github.com/qt-creator/qt-creator/commit/15dcb8b15ffe592131df5b42fff47c7c496ca723 

I  created a backport for a Qt Creator version upgrade: https://github.com/NixOS/nixpkgs/pull/563842
