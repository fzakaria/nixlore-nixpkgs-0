From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Mon, 28 Jul 2025 16:00:14 +0000
Message-ID: <428306.c3127921076@nixpkgs.nixlore.dev>
In-Reply-To: <428306@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#issuecomment-3127921076
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Older versions were included just in case someone really needs them for compatibility or testing. That being said, I’m happy to remove them if minimalism is preferred.
> 
> Yes, please do. There's no point adding them in anticipation of _possible_ demand. If somebody does turn out to need them and have a compelling reason they can open a PR at that point.

Understood. I’ve moved the older versions (16–19) to aliases.nix with a throw, following the style of other removed packages. Let me know if a full removal is preferred instead.
