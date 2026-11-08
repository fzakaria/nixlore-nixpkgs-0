From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: XDG Base Directory Specification environment variables
Date: Sun, 08 Nov 2026 17:11:36 +0000
Message-ID: <432111.c6724498154@nixpkgs.nixlore.dev>
In-Reply-To: <432111@nixpkgs.nixlore.dev>
References: <432111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432111#issuecomment-6724498154
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there something like a reverse deprecation warning, that should be put in 26.11 for that? Something like:

> "`xdg.directories.enable` will be default true in the next release. Here's why you might not want it. Set explicitly to false or true, to get rid of this message (will disappear with release of 27.05)." 

Cloud only be displayed for people who don't have any of the `XDG_*_HOME` set in their env-vars.
