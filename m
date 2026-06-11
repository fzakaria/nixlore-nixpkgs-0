From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Thu, 11 Jun 2026 04:55:51 +0000
Message-ID: <530106.c4677309327@nixpkgs.nixlore.dev>
In-Reply-To: <530106@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#issuecomment-4677309327
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Actually sure looks like Plasma doesn't need it: [github.com/search?q=org%3AKDE%20pkexec&type=code](https://github.com/search?q=org%3AKDE%20pkexec&type=code)
> > > (but the installer image still does, to launch Calamares)
> > 
> > 
> > I found one tiny usage https://invent.kde.org/search?group_id=1568&project_id=2119&scope=blobs&search=pkexec but that doesn't seem that important.
> 
> i believe this might actually wig out kinfocenter, or at least its memory monitor: https://invent.kde.org/plasma/kinfocenter/-/merge_requests/202
> 
> so at least that might need a wrapper to function as people are used to.

This is not the memory monitor, this is running dmidecode to read the DIMM info, and it should probably be using KAuth. Anyway, I don't think it's critical enough to keep pkexec for everyone.
