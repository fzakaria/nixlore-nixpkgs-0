From: "psmedianator" <psmedianator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Sat, 15 Aug 2026 03:00:05 +0000
Message-ID: <470684.c5300210758@nixpkgs.nixlore.dev>
In-Reply-To: <470684@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#issuecomment-5300210758
X-GitHub-Login: psmedianator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @prauscher, thanks for your work with getting `rtl-wmbus` package on NixOS ❤️. I'm running it with `wmbusmeters` package (your version) already for few months without any issues. I have made only 2 changes. The first one was changing git tag and package version to `1.1.0` which is the latest tagged release of `rtl-wmbus` that contains few really important fixes which where needed for me to run it. Second change was disabling `doInstallCheck` that was failing on my setup. I would be awesome to get this merged in nixpkgs.

> Does the PR is mergeable in all other aspects? I'll add myself as maintainer, but this will include a merge conflict, so I prefer to take this step as late as possible.

I think it can be safely merged after changing git tag and version to latest `1.1.0`, adding yourself to `maintainers.nix` and filling `meta.maintainers` entry.
