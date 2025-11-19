From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: fetch patch fixing CVE-2025-12863 in xmlSetTreeDoc
Date: Wed, 19 Nov 2025 13:45:18 +0000
Message-ID: <463018.c3552792864@nixpkgs.nixlore.dev>
In-Reply-To: <463018@nixpkgs.nixlore.dev>
References: <463018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463018#issuecomment-3552792864
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libxml2/-/issues/1012#note_2608283
The supposed libxml2 vulnerability is now contested by the main developer, saying  it isn't even a vulnerability and instead is documented behavior. We *might not* actually have to do anything.

And the breaks do exist, there is more breaks in the upstream CI. I no longer feel confident in merging this. Debian using this patch had lent credibility, but i guess it was too early.
