From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: 3.6.1 -> 3.6.2
Date: Sat, 29 Nov 2025 01:54:29 +0000
Message-ID: <465859.c3590838162@nixpkgs.nixlore.dev>
In-Reply-To: <465859@nixpkgs.nixlore.dev>
References: <465859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465859#issuecomment-3590838162
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, running `qutebrowser --version` I can see `Qt Platform: wayland (Error: wayland-client library not found)`

https://github.com/qutebrowser/qutebrowser/blob/f408f20ad9026695c61d25c8d852c04eed9109f7/qutebrowser/utils/version.py#L1207
https://github.com/qutebrowser/qutebrowser/blob/f408f20ad9026695c61d25c8d852c04eed9109f7/qutebrowser/misc/wmname.py#L113

Seems only this function is used, other wayland functions are not, and this is only to generate better environment traces for reporting bugs.
