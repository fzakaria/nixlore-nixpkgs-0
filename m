From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] zig: replace generated dependencies with fixed-output derivations
Date: Tue, 05 May 2026 15:56:14 +0000
Message-ID: <438523.rc3189833788@nixpkgs.nixlore.dev>
In-Reply-To: <438523.rc3186558179@nixpkgs.nixlore.dev>
References: <438523@nixpkgs.nixlore.dev> <438523.rc3186558179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438523#discussion_r3189833788
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/zig.section.md b/doc/hooks/zig.section.md

> Can this be done without IFD?

Well yes, that's what "converted to JSON in eval" means. The other option we have is make packages include a JSON lockfile that's just the zon converted to JSON, the Dart ecosystem does just that.

> I would definitely prefer separate dependencies

I prefer that way too, it's better for SBOMs.
