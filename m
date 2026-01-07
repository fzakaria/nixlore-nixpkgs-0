From: "maikelthedev" <maikelthedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thelounge: sqlite3 fails to load
Date: Wed, 07 Jan 2026 11:36:40 +0000
Message-ID: <477707.c3718473799@nixpkgs.nixlore.dev>
In-Reply-To: <477707@nixpkgs.nixlore.dev>
References: <477707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477707#issuecomment-3718473799
X-GitHub-Login: maikelthedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the source code of thelounge and tried to built it, it didn't work without python313Packages.distutils but once added, sqlite3 was working fine.
