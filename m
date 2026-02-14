From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.mpv-cheatsheet-ng: init at 0.1.0
Date: Sat, 14 Feb 2026 15:39:44 +0000
Message-ID: <490264.c3902075552@nixpkgs.nixlore.dev>
In-Reply-To: <490264@nixpkgs.nixlore.dev>
References: <490264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490264#issuecomment-3902075552
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, I'm not sure if this would be the right way.
> Replacing a kinda niche script with a 30 minute old repo without any users and reviewers...

I don't disagree. I created the Lua version to scratch my own itch. If we can fix the build for the original one I would also be fine with that.

> I created some suggestions, I don't know why the preview looks off and doesn't show any content in the removed sections.

:shrug:, it is weird...

> Why did you use `stdenvNoCC` instead of the provided `buildLua` script? Is there a reason for it?

No reason, I used the same structure as the original version, which was JavaScript and therefore didn't use `buildLua`. I've now updated the package to use it.
