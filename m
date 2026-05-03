From: "rohan-datar" <rohan-datar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacsPackages.ghostel
Date: Sun, 03 May 2026 03:23:28 +0000
Message-ID: <515993.c4365296116@nixpkgs.nixlore.dev>
In-Reply-To: <515993@nixpkgs.nixlore.dev>
References: <515993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515993#issuecomment-4365296116
X-GitHub-Login: rohan-datar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar enough with zig's build system to diagnose the error here, but ghostel does have a method of downloading a pre-compiled module from their github releases. Perhaps we can do that in macos instead of trying to build the zig module directly? This would mirror how nixpkgs manages ghostty, with the `ghostty` package for linux, and the `ghostty-bin` package for darwin.
