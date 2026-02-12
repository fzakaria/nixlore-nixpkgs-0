From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] android-image-kitchen: init at 0-unstable-2025-10-17
Date: Thu, 12 Feb 2026 17:32:15 +0000
Message-ID: <449137.c3892338368@nixpkgs.nixlore.dev>
In-Reply-To: <449137@nixpkgs.nixlore.dev>
References: <449137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449137#issuecomment-3892338368
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I built it and the unpackimg.sh and other shell scripts weren't in bin. Should they be there?

Hey, sorry for the long wait. Should be fixed now.

I've also decided to patch the scripts to use $PATH instead of hardcoding the programs.
