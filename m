From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: drop
Date: Sat, 07 Nov 2026 13:11:47 +0000
Message-ID: <582838.c6707383425@nixpkgs.nixlore.dev>
In-Reply-To: <582838@nixpkgs.nixlore.dev>
References: <582838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582838#issuecomment-6707383425
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> its not, but i also i dont think arguing over it is worth while. the removal from nixpkgs literally means nothing, it can be reverted with a single click. for users that have been hit with the removal, well, add a nixpkgs input and use brave from there 🤷, its really not a big deal. You're acting as if we carried out a capital sentence on brave or something, its just a commit.

Nobody is claiming the removal is irreversible. The question is whether it was justified and handled appropriately—not whether Git(hub) has a revert button.

Pinning an older nixpkgs input restores access to Brave, but it doesn’t provide ongoing security updates. That’s a particularly weak workaround when timely security updates are the stated reason for removal. Adding third party flakes/nurs/etc also introduce security risks.

You’re free to consider the disruption minor. But judging from the reaction of this PR and discussion among other places like reddit for example, many don't consider this inconsequential. This handling has caused unnecessary drama and friction in the Nix community.

Plus, I saw @buckley310 already put huge effort in the process of getting a flake stood up due to the consequence of this PR, is he willing to come back even if we have a volunteer committer now? I don't know.
