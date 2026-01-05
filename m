From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: 5.0.0 -> 5.0.1
Date: Mon, 05 Jan 2026 14:45:16 +0000
Message-ID: <472250.c3710729573@nixpkgs.nixlore.dev>
In-Reply-To: <472250@nixpkgs.nixlore.dev>
References: <472250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472250#issuecomment-3710729573
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katexochen I think the PR needs to be rebase (not sure how to tell @r-ryantm to do it though).

1. PR was created on Dec 18 based on commit 71a32c3bcd64
2. Dec 19 - TWO critical commits were merged to master AFTER the PR was created:
  - 1678a7cb21dc - Added version-specific patch logic for docker_25
  - 629a4a3ee720 - Fixed docker-compose version reporting (v2→v5)
3. The PR branch is missing these fixes

I did try locally (rebasing against master) and it succeeds 👼🏼
