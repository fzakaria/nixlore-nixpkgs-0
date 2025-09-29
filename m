From: "not-mln" <not-mln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyboard backlight no work out off hibernate !
Date: Mon, 29 Sep 2025 22:28:03 +0000
Message-ID: <446562.c3349263844@nixpkgs.nixlore.dev>
In-Reply-To: <446562@nixpkgs.nixlore.dev>
References: <446562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446562#issuecomment-3349263844
X-GitHub-Login: not-mln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've found the reason. If you restart the hid_asus module after waking up from hibernation, the keyboard backlight starts to adjust!!!

sudo modprobe -r hid_asus
sudo modprobe  hid_asus
