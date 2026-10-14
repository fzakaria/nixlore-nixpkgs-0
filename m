From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: 7.81 -> 7.82
Date: Wed, 14 Oct 2026 00:00:52 +0000
Message-ID: <573557.c6157772177@nixpkgs.nixlore.dev>
In-Reply-To: <573557@nixpkgs.nixlore.dev>
References: <573557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573557#issuecomment-6157772177
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine for basic usage, looks like the IME support that was added in 7.81 isn't working though. `swell-generic-gdk: GTK+ requested but not found`. It's likely that we just didnt catch this before because you have to enable it.

I'll try to look into it a bit.
