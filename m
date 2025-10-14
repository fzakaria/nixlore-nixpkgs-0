From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osdlyrics: Unable to start daemon
Date: Tue, 14 Oct 2025 12:23:00 +0000
Message-ID: <431993.c3401530162@nixpkgs.nixlore.dev>
In-Reply-To: <431993@nixpkgs.nixlore.dev>
References: <431993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431993#issuecomment-3401530162
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the main executable to find the units, you need to add it to `services.dbus.packages`;

But the second error needs fixing; at some point this derivation should have been migrated to `wrapGAppsNoGuiHook` + `gobject-introspection`.
