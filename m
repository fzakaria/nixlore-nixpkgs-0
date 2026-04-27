From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lpac, easylpac: fix Darwin build
Date: Mon, 27 Apr 2026 10:14:03 +0000
Message-ID: <513669.c4326088421@nixpkgs.nixlore.dev>
In-Reply-To: <513669@nixpkgs.nixlore.dev>
References: <513669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513669#issuecomment-4326088421
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have a Mac to test with - I suppose since OSX is missing libmbim and libqmi support, only USB PC/SC readers can be used? Anyway, once you update the PR to include the now-merged 0.8.0.3 EasyLPAC this all seems good.

The drop-down selection allowed me to choose between at and pcsc. I don't have the USB reader with me, so I couldn't test actual communication on MacOS, but I'm somewhat confident it'll work, as pcsclite stuff is provided by the apple framework.

Edit: I got a 'regular size' smart card reader, and EasyLPAC can indeed show it in the device selection. I didn't try to fit the pins of a eSIM SIM card to it, but this should be sufficient as a test case:

https://github.com/user-attachments/assets/ce4c0d77-1c8f-447d-9af1-44db0a852f47
