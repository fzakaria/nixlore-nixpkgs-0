From: "jip149" <jip149@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdrive: init at 4.0.4
Date: Tue, 13 Oct 2026 14:51:26 +0000
Message-ID: <536261.c6148328473@nixpkgs.nixlore.dev>
In-Reply-To: <536261@nixpkgs.nixlore.dev>
References: <536261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536261#issuecomment-6148328473
X-GitHub-Login: jip149
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @FelixLusseau

I sucessfully use this package by removing:
* the entire patch
* the preConfigure script
* the line ` mv $out/kDrive/sync-exclude.lst $out/bin` from postInstall script

AFAIK these are not useful anymore because of upstream changes.
