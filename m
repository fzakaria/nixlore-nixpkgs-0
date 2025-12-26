From: "Ruahh" <Ruahh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: siril: fails to launch on x86_64
Date: Fri, 26 Dec 2025 15:42:16 +0000
Message-ID: <474239.c3693031911@nixpkgs.nixlore.dev>
In-Reply-To: <474239@nixpkgs.nixlore.dev>
References: <474239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474239#issuecomment-3693031911
X-GitHub-Login: Ruahh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running a nix-shell  `nix-shell -p siril exiftool darktable libraw gsettings-desktop-schemas xdg-utils` worked, and seems to have created some persistent files that were missing. It's working out of the shell now. Not sure which package specifically solved it.
Resolved? 
Maybe a check or dependency something could be added to the pkg install for others on fairly minimal installs like me?
