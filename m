From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chevron: init at 0.5.1
Date: Tue, 19 May 2026 20:46:03 +0000
Message-ID: <522033.c4491899114@nixpkgs.nixlore.dev>
In-Reply-To: <522033@nixpkgs.nixlore.dev>
References: <522033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522033#issuecomment-4491899114
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to not be in line with [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), specifically [pkgs/Quick Start to Adding a Package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package):

> - Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.

and

> - How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. 

seeing as upstream is primarily developed by you, has no stars, has no issues/pull requests from users and is only 3 months old. Of course, given that you've packaged a flake, anyone can still use the program even without it being in nixpkgs.
