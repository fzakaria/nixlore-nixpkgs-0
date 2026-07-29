From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: distribute the SKILL.md file
Date: Wed, 29 Jul 2026 09:09:34 +0000
Message-ID: <546881.c5115528955@nixpkgs.nixlore.dev>
In-Reply-To: <546881@nixpkgs.nixlore.dev>
References: <546881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546881#issuecomment-5115528955
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing we could do is symlink `$out/share/herdr/skills` to `$out/skills`.

I'm not a big fan of this, to be honest. `$out/share` is the de-facto standard for distributing extra stuff with a program, while *nothing* uses `$out/skills`. It introduces non-standard behavior with no/a very small tangible benefit.
