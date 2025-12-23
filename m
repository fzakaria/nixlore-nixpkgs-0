From: "Arroquw" <Arroquw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: crash when login to bambu lab cloud
Date: Tue, 23 Dec 2025 08:45:24 +0000
Message-ID: <440951.c3685760296@nixpkgs.nixlore.dev>
In-Reply-To: <440951@nixpkgs.nixlore.dev>
References: <440951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440951#issuecomment-3685760296
X-GitHub-Login: Arroquw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that the appImage variant works. I ran into the locale problem as well, but just deleting the "language" key from `~/.config/BambuStudio/BambuStudio.conf` entirely made it work fine.
