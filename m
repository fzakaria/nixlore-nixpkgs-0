From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: add missing gettext dependency
Date: Tue, 27 Jan 2026 18:02:30 +0000
Message-ID: <484456.c3806672325@nixpkgs.nixlore.dev>
In-Reply-To: <484456@nixpkgs.nixlore.dev>
References: <484456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484456#issuecomment-3806672325
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you post text of those error messages instead of images?

I could. But the screenshots were mostly to show the warnings and it's successful suppression.

> What are the consequences of it using .po files?

AFAIK there might exist performance penalty.
- Text-based .po files requires parsing on every time it starts
- .po files remain in memory as parsed text structures
- .mo files can be memory-mapped and accessed more efficiently
- possibly necessary for proper i18n support (but I don't know the specifics)

I picked this issue from looking into Godot logs.
It is displayed in `yellow`, even if it wasn't that important, suppressing it is good.
