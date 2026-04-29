From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waterfox: init at 6.6.12
Date: Wed, 29 Apr 2026 18:28:41 +0000
Message-ID: <514810.c4346438241@nixpkgs.nixlore.dev>
In-Reply-To: <514810@nixpkgs.nixlore.dev>
References: <514810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514810#issuecomment-4346438241
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello there and welcome to `nixpkgs`!
I'd like to note a few things:
- Browser can reside in `pkgs/by-name` too (it's very much preferred) 
- There are currently two open implementations of Waterfox for `nixpkgs`. See #388679 and #475318. The first one is using the upstream binaries, the second one is built from source.
- Browsers here require at least one commiter as a maintainer (a person with write access).
https://github.com/NixOS/nixpkgs/blob/92fab1ae974fc2a76c57c1a11dd4783f2d3f3191/pkgs/README.md?plain=1#L61-L62
