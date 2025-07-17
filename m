From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 20:16:43 +0000
Message-ID: <425831.c3085345758@nixpkgs.nixlore.dev>
In-Reply-To: <425831@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#issuecomment-3085345758
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I just noticed the GitHub Action. That will show up in the edit history of every PR, right? I would sort of like to avoid that. I’m not sure why we need to ensure that gets added but not the rest of the checklist. I prefer just removing the footer entirely but if it’s controversial then I’d rather leave it in than move part of the template to CI.

Edit: otherwise I think this looks good but there is still of course work to be done afterwards. I don’t think https://github.com/NixOS/nixpkgs/pull/425516 should necessarily be closed unless @llakala feels this PR is incompatible with it.
