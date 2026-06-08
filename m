From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: 3.0.8 -> 3.2.4
Date: Mon, 08 Jun 2026 22:32:31 +0000
Message-ID: <505244.c4654121988@nixpkgs.nixlore.dev>
In-Reply-To: <505244@nixpkgs.nixlore.dev>
References: <505244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505244#issuecomment-4654121988
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

What's your take regarding the [security issues](https://gitlab.gnome.org/GNOME/gimp/-/work_items?sort=created_date&state=all&search=CVE&first_page_size=100) for gimp and the stable branch?

It looks like *some* of the fixes are or were backported to the `3.0` branch. For example the previously mentioned CVE-2026-2271 [was already fixed in 3.0.8](https://gitlab.gnome.org/GNOME/gimp/-/commit/0e63f096fa5f7dc3fae0a8e865fd5a05ebe45da8). There are [other relevant changes in the 3.0 branch](https://gitlab.gnome.org/GNOME/gimp/-/commits/gimp-3-0?ref_type=heads), like for example the commit handling CVE-2026-2239.

For the record, I'm not being alarmist here. I don't think anyone's threat model should have gimp in a load-bearing position :sweat_smile:. I'm just curious to hear your thoughts.
