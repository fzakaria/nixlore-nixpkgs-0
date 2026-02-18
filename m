From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: fix darwin build
Date: Wed, 18 Feb 2026 03:50:47 +0000
Message-ID: <438033.c3918419804@nixpkgs.nixlore.dev>
In-Reply-To: <438033@nixpkgs.nixlore.dev>
References: <438033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438033#issuecomment-3918419804
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will slightly conflict with https://github.com/NixOS/nixpkgs/pull/487711, long term it would be nice to move some of the darwin specific code into the hook.

I made some testing, and we could add a few changes to the hook, so it handles Darwin apps better. It is working fine.
Just for reference
[signal-desktop-electron-wrap-hook](https://github.com/NixOS/nixpkgs/compare/master...iamanaws:nixpkgs:pkgs/signal-desktop-electron-wrap-hook)
