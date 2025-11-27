From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] projtlauncher: add package
Date: Thu, 27 Nov 2025 01:03:07 +0000
Message-ID: <464679.c3583740249@nixpkgs.nixlore.dev>
In-Reply-To: <464679@nixpkgs.nixlore.dev>
References: <464679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464679#issuecomment-3583740249
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, your project is currently very immature and unpopular, and we've already packaged Prism Launcher, so we can't merge it for now. It's not that once you solve the branding problem I mentioned, we'll merge it.

Unlike AUR, we need build and storage resources (both of which cost money and are not cheap) to support our service. We have people who periodically monitor the build status of the packages and fix any formatting issues. That's why we have a minimum requirement for the popularity of newly added packages.

If you want to distribute your package to Nix users, you can choose other methods, such as flake or NUR.

Please see https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package
