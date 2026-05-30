From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp: scaling .png after drop pasting crash-terminates the program
Date: Sat, 30 May 2026 08:56:48 +0000
Message-ID: <513251.c4582333651@nixpkgs.nixlore.dev>
In-Reply-To: <513251@nixpkgs.nixlore.dev>
References: <513251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513251#issuecomment-4582333651
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the trace, it looks to me like the warning itself is the the originator of the crash. But I am unable to reproduce with 3.0.8. Can you by chance reproduce it on unstable or master? The latter now contains GIMP 3.2.

Searching for `gegl_tile_dup` and `abort` found me a [similar issue](https://gitlab.gnome.org/GNOME/gimp/-/work_items/11229), what _Debug policy_ do you have configured in _Edit_ → _Preferences_ → _Debugging_?
