From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `$out/skills` vs `$out/share/$pname/skills`
Date: Tue, 25 Aug 2026 03:06:18 +0000
Message-ID: <547426.c5404529102@nixpkgs.nixlore.dev>
In-Reply-To: <547426@nixpkgs.nixlore.dev>
References: <547426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547426#issuecomment-5404529102
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this requires a vote or anything. We can reach a simple consensus here. I think @jopejoe1 brought up a logical point and is authoritative enough.

My question is should we do:
```
./result/share/skills/gh-stack/gh-stack/SKILL.md
```
or
```
./result/share/skills/gh-stack/SKILL.md
```
?

EDIT:
Oh I see these may be different skills in the same project:
For `hunk`
```
$ ls -l ./result/share/skills/hunk/
dr-xr-xr-x - root 31 Dec  1969 hunk-extensions
dr-xr-xr-x - root 31 Dec  1969 hunk-review
```

Just more evidence idk how any of this works lol
