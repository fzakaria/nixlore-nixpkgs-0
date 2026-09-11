From: "Mrx436" <Mrx436@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliamp: installed cliamp.desktop and icon
Date: Fri, 11 Sep 2026 12:14:55 +0000
Message-ID: <560675.c5634288091@nixpkgs.nixlore.dev>
In-Reply-To: <560675@nixpkgs.nixlore.dev>
References: <560675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560675#issuecomment-5634288091
X-GitHub-Login: Mrx436
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a new commit and as you suggested i used copyDesktopItems and makeDesktopItem to create the .desktop file and for the icon i had to copy it from $src to the right folder. This time i used mkdir and cp instead of install.
