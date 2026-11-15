From: "luanalatte" <luanalatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutter: core dumps at startup since version 51.0 (potential nvidia driver interaction)
Date: Sun, 15 Nov 2026 22:08:46 +0000
Message-ID: <587731.c6902164439@nixpkgs.nixlore.dev>
In-Reply-To: <587731@nixpkgs.nixlore.dev>
References: <587731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587731#issuecomment-6902164439
X-GitHub-Login: luanalatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here. I can report that applying this patch fixes the issue

https://gitlab.gnome.org/GNOME/mutter/-/work_items/5204#note_2931428
