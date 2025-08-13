From: "Vonsild" <Vonsild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maestral-gui: v1.9.4 thinks it is v1.9.3 and wants to update
Date: Wed, 13 Aug 2025 11:34:38 +0000
Message-ID: <433048.c3183440609@nixpkgs.nixlore.dev>
In-Reply-To: <433048@nixpkgs.nixlore.dev>
References: <433048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433048#issuecomment-3183440609
X-GitHub-Login: Vonsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. It took a few tries, but yes, that worked.

I unchecked "Start Maestral on login", quit the program, opened Maestral from the menu (which gave me v1.9.4) and checked the box. After reboot, it's running v1.9.4

I looked in /nix/store, and there were indeed a couple of entries for v1.9.3

After running `nix-collect-garbage` again, the v1.9.3 have disappeared.

I'm still unclear on why it was there at all, but whatever reference kept it there seems to be gone now :)
