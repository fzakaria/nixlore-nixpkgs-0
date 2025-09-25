From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Thu, 25 Sep 2025 20:24:11 +0000
Message-ID: <445583.c3335815681@nixpkgs.nixlore.dev>
In-Reply-To: <445583@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#issuecomment-3335815681
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On discord, I was reminded a system can have both x11 and wayland, where the user chooses in the login manager which one to run. (thanks, @player131007 and @adisbladis !)
So I made 4 options: ``x11.enable``, ``wayland.enable``, ``x11Package`` and ``waylandPackage``.
Does that seem reasonable?
