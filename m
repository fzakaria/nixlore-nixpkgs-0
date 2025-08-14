From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vital: add desktop entry, set license to unfree
Date: Thu, 14 Aug 2025 22:52:39 +0000
Message-ID: <433015.c3190088858@nixpkgs.nixlore.dev>
In-Reply-To: <433015@nixpkgs.nixlore.dev>
References: <433015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433015#issuecomment-3190088858
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look good to me! We originally had marked Vital as being unfree and gpl-licensed because its v1.0.X source code is available under a GPL license on github, but since it hasn't been updated in a while, it's probably fine to change it. Also a good idea because of the EULA you mentioned.

I wonder though, would it maybe be better to get the desktop file from the official Vital debian file? As @simon-laux and I discovered in https://github.com/NixOS/nixpkgs/issues/430221, the older Vital releases (1.0.8 and below) have a debian package that contains a .desktop file, along with different-sized icons and the copyright information for Vital. What do you think about using this instead?
