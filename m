From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: use substituters for new packages, without rebuilding with new substituters first
Date: Fri, 07 Nov 2025 11:57:07 +0000
Message-ID: <459413.c3502143940@nixpkgs.nixlore.dev>
In-Reply-To: <459413@nixpkgs.nixlore.dev>
References: <459413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459413#issuecomment-3502143940
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New substituters first need to be added to nix.conf file - this is done via first rebuild. After that nix sees them and can use for new packages
