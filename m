From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf: disable tests that fail on Darwin, adopt
Date: Fri, 28 Nov 2025 23:33:39 +0000
Message-ID: <466035.c3590695453@nixpkgs.nixlore.dev>
In-Reply-To: <466035@nixpkgs.nixlore.dev>
References: <466035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466035#issuecomment-3590695453
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not like it is impossible to create a build environment in which a GUI is available.

That's a design decision within nixpkgs (and our infrastructure) and well above my pay grade. Not having the GUI in the build loop helps us maintain reproducibility among other things. (If you knew how many graphing tests we have to disable due to subpixel font rendering differences between platforms...)
