From: "boredsquirrel" <boredsquirrel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: polkit native privilege escalation
Date: Sat, 06 Sep 2025 22:15:10 +0000
Message-ID: <440701.c3263251926@nixpkgs.nixlore.dev>
In-Reply-To: <440701@nixpkgs.nixlore.dev>
References: <440701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440701#issuecomment-3263251926
X-GitHub-Login: boredsquirrel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how run0 support works. Afaik run0 runs everything as root, and I found no way to specify what can and what cannot be ran without a password.

making only the needed parts polkit aware sounds like a good idea!
