From: "MuntasirSZN" <MuntasirSZN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-luminous: 0.1.21 -> 0.1.22
Date: Tue, 10 Nov 2026 02:55:41 +0000
Message-ID: <584972.c6757657813@nixpkgs.nixlore.dev>
In-Reply-To: <584972@nixpkgs.nixlore.dev>
References: <584972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584972#issuecomment-6757657813
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/search?q=repo%3Awaycrate%2Fxdg-desktop-portal-luminous+glib&type=code

cairo-rs needs glib. cairo-sys-rs needs glib-sys. (cairo-rs depends on cairo-sys-rs) This is because libwaysip needs pango, cairo and others, pulling glib.
