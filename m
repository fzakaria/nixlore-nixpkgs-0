From: "powerofthe69" <powerofthe69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome: Stopped rendering CJK characters
Date: Fri, 21 Nov 2025 06:00:05 +0000
Message-ID: <463615.c3561518550@nixpkgs.nixlore.dev>
In-Reply-To: <463615@nixpkgs.nixlore.dev>
References: <463615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463615#issuecomment-3561518550
X-GitHub-Login: powerofthe69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright so I took a screenshot of multiple things across the three versions of Chrome starting with what works, `141.0.7390.122` next to both `142.0.7444.134` and `142.0.7444.175`, all running in their own temporary directories. 122 is running in `/tmp/chrome-old-version`, 134 is in `/tmp/chrome-7444-134-version`, and 175 is in `/tmp/chrome-new-version`.

I've zoomed in on the `chrome://version` and `chrome://settings/font` pages to the same extent for visibility. Note; althought the font pages for Chrome all say "custom", I haven't changed anything about my font aside from in `gnome-tweaks`, which is set to Inter to mirror Fedora's move to Inter as the default system font. It is unchanged for any of the chrome instances. Also, aside from Inter, I have no other font packages that aren't baseline on my NixOS.

https://github.com/user-attachments/assets/33b7bdd2-14f6-4d2b-999d-bd5e9d01343b

https://github.com/user-attachments/assets/a2632c99-05fb-4c46-b3ad-a54e7fd087a7

https://github.com/user-attachments/assets/9d97aac7-8611-4b71-a869-1991168e699d

EDIT: For testing purposes, if you'd like to tell me what the default font is meant to be, I can certainly try swapping my Inter back to it - but I'd assume it wouldn't change the outcome if that package is remaining the same and Chrome is the only one being updated
