From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Mon, 12 Jan 2026 17:11:51 +0000
Message-ID: <478575.c3739598519@nixpkgs.nixlore.dev>
In-Reply-To: <478575@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#issuecomment-3739598519
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I will test later, this may get rid of all rebuilds.

If it does, I'll add additional commits to reduce the list of excluded attrs again, we'll have to see what makes sense there. This will cause rebuilds again, but we'll know why. 

Everything else would then go in follow-up PRs.
