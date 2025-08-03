From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {nukeReferences,removeReferencesTo}: simplify and fix quoting
Date: Sun, 03 Aug 2025 22:21:27 +0000
Message-ID: <430768.c3148736609@nixpkgs.nixlore.dev>
In-Reply-To: <430768@nixpkgs.nixlore.dev>
References: <430768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430768#issuecomment-3148736609
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already built a ton of stuff on Darwin. I didn’t check if it bootstraps on Linux, although it really ought to considering it’s just rearranging nop conditions. (I also didn’t test whether it fixes filenames with spaces in it, but the `eval` that broke that was removed.)
