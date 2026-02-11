From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: fix linux build
Date: Wed, 11 Feb 2026 04:21:27 +0000
Message-ID: <485380.rc2791344564@nixpkgs.nixlore.dev>
In-Reply-To: <485380.rc2785415537@nixpkgs.nixlore.dev>
References: <485380@nixpkgs.nixlore.dev> <485380.rc2785415537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485380#discussion_r2791344564
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/wrapper/wrapper.sh b/pkgs/development/compilers/swift/wrapper/wrapper.sh

> I was trying to use the following patch

> adding another case alongside -isystem | -idirafter in the match arm?

These two things together worked.  Thanks for the help!
