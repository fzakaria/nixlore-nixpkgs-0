From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gnupg25: init at 2.5.24"
Date: Sat, 05 Dec 2026 16:24:30 +0000
Message-ID: <597953.c7441281754@nixpkgs.nixlore.dev>
In-Reply-To: <597953@nixpkgs.nixlore.dev>
References: <597953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597953#issuecomment-7441281754
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, hey, let's try not to escalate things here, okay?

I don't have a view on how this particular bit of software gets packaged. There's clearly a conflict between you and the people with the responsibility for maintaining this area, and in such cases of conflict, let's take things slow and talk them out.

The recent commentary starting [here](https://github.com/NixOS/nixpkgs/pull/515601#issuecomment-7168478720), looks, to this outsider, like it was going in a productive direction. I don't think anything there was about ego, self-gratification, or demanding any demeaning behavior. If there's something unsatisfactory about how that was playing out, please bring it up there (civilly!), and if you and the maintainers can't find consensus on the technical direction and you think the maintainers are really botching things, we can have the core team review the situation.

In the meantime, this PR makes sense to prevent people on unstable from taking a dependency on something that seems like it's in flux.
