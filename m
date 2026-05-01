From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos-test-driver: use info/error/debug log feature more"
Date: Fri, 01 May 2026 22:34:39 +0000
Message-ID: <511866.c4361958079@nixpkgs.nixlore.dev>
In-Reply-To: <511866@nixpkgs.nixlore.dev>
References: <511866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511866#issuecomment-4361958079
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re. #509655 I left a comment over there. I think the source of our disagreement is that a test is not only about your own software, but also all the other software it interacts with and I don't think it's correct to assume that the author of a test has the same knowledge about all the peripheral software as they do for the software they're actually testing, but that's not directly related to this PR.

>  But normal users, especially outside nixpkgs, can loglevel/mute/allowlist whatever they like and we also use debug(...) a lot to make life nicer for them.

What I don't understand here is, isn't https://github.com/NixOS/nixpkgs/pull/511866#discussion_r3113562716 something that's also valuable for persona A and should thus be `info`?
