From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ziptools: init at 0.1.0
Date: Sun, 24 Aug 2025 01:15:55 +0000
Message-ID: <436029.c3217524775@nixpkgs.nixlore.dev>
In-Reply-To: <436029@nixpkgs.nixlore.dev>
References: <436029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436029#issuecomment-3217524775
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package seems really new though. At the moment the repo seems like the first commit was 8-ish hours ago. Might be worth taking a look at or using in a derivation for now if you need it, and then adding it here once the package is more mature.

I tested the package at least works with nixpkgs by using the `legacyPackages` stuff + an overlay to override unzip & zip. Managed to build `llvm` which built it from one of the `docbook_xml_dtd` packages, ~50 rebuilds and 0 failures. At least that integration is working. I do agree the package is quite new and likely not mature but for a 0.1.0, it does the job.
