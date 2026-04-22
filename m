From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge-bot: add `no ci errors` to checklist
Date: Wed, 22 Apr 2026 23:33:30 +0000
Message-ID: <512554.c4300616579@nixpkgs.nixlore.dev>
In-Reply-To: <512554@nixpkgs.nixlore.dev>
References: <512554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512554#issuecomment-4300616579
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose of auto merge is to let GitHub merge the PR once rulesets (like `no PR failure` status check) are satisfied.

We already document:

> Sometimes GitHub gets stuck after enabling Auto Merge. In this case, leaving another approval should trigger the merge.

in the bot comment when it uses Auto Merge. And we already use a direct enqueue when possible.

I'm not sure there's anything more to do?
