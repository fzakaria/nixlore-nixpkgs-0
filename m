From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-panel: no icon in tasklist
Date: Thu, 13 Nov 2025 13:58:36 +0000
Message-ID: <461224.c3527959360@nixpkgs.nixlore.dev>
In-Reply-To: <461224@nixpkgs.nixlore.dev>
References: <461224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461224#issuecomment-3527959360
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright the upstream issue is https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/issues/271. So the fix will be

- gdk-pixbuf 2.44.4 #460079
