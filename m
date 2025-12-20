From: "brubsby" <brubsby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pfgw: init at 4.1.5
Date: Sat, 20 Dec 2025 02:39:13 +0000
Message-ID: <472590.c3677267269@nixpkgs.nixlore.dev>
In-Reply-To: <472590@nixpkgs.nixlore.dev>
References: <472590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472590#issuecomment-3677267269
X-GitHub-Login: brubsby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The required gwnum version for PFGW is defined within the PFGW source, so an update.sh script has been included that:
1. updates PFGW's version if new SVN commits are detected
2. checks PFGW's source for updates to the required gwnum version
3. updates the pinned gwnum version accordingly

And gwnum includes an update.sh that checks for new versions in the slightly nonstandard gimps download directory.
