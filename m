From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: 2.44.5 -> 2.44.6
Date: Mon, 27 Apr 2026 13:57:54 +0000
Message-ID: <507383.c4327564283@nixpkgs.nixlore.dev>
In-Reply-To: <507383@nixpkgs.nixlore.dev>
References: <507383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507383#issuecomment-4327564283
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change includes a security fix (CVE-2026-5201), and will need to be backported.

 - https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/blob/cbbcb7f1b6334b5ca6c644aca2f0a8a0067aec58/NEWS#L9
 - https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/issues/304
 - https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/merge_requests/266
