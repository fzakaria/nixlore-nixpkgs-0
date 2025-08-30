From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: fix meta shadowing
Date: Sat, 30 Aug 2025 20:06:39 +0000
Message-ID: <438707.r3171206503@nixpkgs.nixlore.dev>
In-Reply-To: <438707@nixpkgs.nixlore.dev>
References: <438707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438707#pullrequestreview-3171206503
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

SGTM, thanks!

Q: can we trust [eval](https://github.com/NixOS/nixpkgs/actions/runs/17347973877/job/49250439181?pr=438707) when it comes to `vimPlugins` or does the `hydraPlatforms = []` mess with it?
It would be a shame to accidentally merge an eval failure if one of those `old.meta`s doesn't actually exist...

EDIT: I guess seeing as `hydraPlatforms` is part of `meta`, CI must be able to evaluate `meta` in order to know there are no hydra platforms... Logically, we must be ok.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
