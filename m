From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.updater: write json files instead of editing nix
Date: Mon, 12 Oct 2026 03:36:32 +0000
Message-ID: <573007.c6117283129@nixpkgs.nixlore.dev>
In-Reply-To: <573007@nixpkgs.nixlore.dev>
References: <573007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573007#issuecomment-6117283129
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are we sure this works with the detection in CI? 
The reason I moved this from json to nix files in the first place was, that CI didn't correctly detect which package was changed when the json files was modified and thus not adding maintainers to PRs. 

However this was before the by-name move. I think it's very much possible that CI is better able to detect this for by-name packages.
