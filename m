From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgloader: Downgrade sbcl to 2.4.6 to fix build
Date: Wed, 04 Mar 2026 14:58:20 +0000
Message-ID: <496575.c3998086908@nixpkgs.nixlore.dev>
In-Reply-To: <496575@nixpkgs.nixlore.dev>
References: <496575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496575#issuecomment-3998086908
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite sure what happened with the x86_64 build there, the output looks to me like the compiler ran out of heap space? That might be because I'm emulating x86_64 via rosetta on my Mac, so not sure this is really broken.
