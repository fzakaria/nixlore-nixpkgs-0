From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: avoid builtin libraries where possible
Date: Tue, 30 Sep 2025 13:22:50 +0000
Message-ID: <444063.c3352139962@nixpkgs.nixlore.dev>
In-Reply-To: <444063@nixpkgs.nixlore.dev>
References: <444063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444063#issuecomment-3352139962
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > decide what to do about "System-provided icu4c or harfbuzz cause known issues for GDExtension (see github.com/
> 
> This was the only outstanding thing for me, but nobody has brought up any concerns.

I've been busy so I wasn't able to review your PR. But I think, this kind of PR is really needed. Godot builds take too long.

>  I think I'll leave it in this state in the hope that this won't be a practical problem with nixpkgs builds.

Seems an upstream issue. And to be fixed at upstream?
