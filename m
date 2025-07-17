From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ryujinx: remove; ryubing: remove
Date: Thu, 17 Jul 2025 23:43:39 +0000
Message-ID: <425950.c3085861645@nixpkgs.nixlore.dev>
In-Reply-To: <425950@nixpkgs.nixlore.dev>
References: <425950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425950#issuecomment-3085861645
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don’t see the argument from a legal perspective for removing Ryujinx but only refusing to build Ryubing. If we’re doing this for legal reasons then the remedy (if any) should be the same for both, and if we’re removing Ryujinx for being unmaintained then that’s a separate matter.

`hydraPlatforms = [ ];` is not very reliable since anything else can still pull it in and make it get built. I think I would lean towards just keeping these or removing them both outright, but I don’t have a strong opinion between the two.

Edit: Though I feel like our reasoning for keeping Ryujinx but not Yuzu was basically “DMCAs haven’t happened for Ryujinx yet” so that might point towards removal for consistency.
