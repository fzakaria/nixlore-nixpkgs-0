From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distroshelf: 1.0.15 -> 1.3.0
Date: Tue, 09 Dec 2025 15:57:59 +0000
Message-ID: <468565.c3633013334@nixpkgs.nixlore.dev>
In-Reply-To: <468565@nixpkgs.nixlore.dev>
References: <468565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468565#issuecomment-3633013334
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The terminal issue might come from the "vte" package. Maybe from here: [gitlab.gnome.org/GNOME/vte/-/blob/master/src/spawn.cc#L320](https://gitlab.gnome.org/GNOME/vte/-/blob/master/src/spawn.cc#L320) but I'm not sure what to replace `/bin:/usr/bin` with. Maybe with `/run/current-system/sw/bin`

It's weird that parsing PATH isn't enabled by default, maybe for security reasons? @bobby285271 @jtojnar do you think we should flip `m_search_path` to true or replace default paths with nix profile paths here?
