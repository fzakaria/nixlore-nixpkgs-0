From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 09:22:47 +0000
Message-ID: <447265.c3350905411@nixpkgs.nixlore.dev>
In-Reply-To: <447265@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#issuecomment-3350905411
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand the rationale behind this PR.

> This requires custom update logic and can result in large differences between versions.

https://github.com/NixOS/nixpkgs/blob/275c896fc49da6b72d2ae38ce38f1d8fa890e732/pkgs/by-name/cl/claude-code/update.sh#L1-L10

It seems that the current update logic is simple enough

------

Furthermore, this PR is not superior in terms of size or platform support.

In terms of size, the Claude code supported by NodeJS can reuse the Node binary, reducing the actual user installation size.

In terms of platform support, the platform support has been reduced from a large number of NodeJS platforms to only four. For example, important x86 and Linux users will be unable to use it.

------

I support add this the native package compiled from bun to nixpkgs, but I think the default name claude-code should be reserved for better packages.

Maybe add claude-code-bun or claude-code-native as this package?
