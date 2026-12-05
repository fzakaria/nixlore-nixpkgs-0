From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/security-ca-rollover
Date: Sat, 05 Dec 2026 11:15:45 +0000
Message-ID: <597847.c7437050892@nixpkgs.nixlore.dev>
In-Reply-To: <597847@nixpkgs.nixlore.dev>
References: <597847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597847#issuecomment-7437050892
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see what problem this solves. Why not update the system and switch to the latest (up-to-date) generation? There's little benefit and major drawbacks to having a separate update path for a system component, and this would encourage users to stop updating their systems, and at that point it won't matter if you have an up-to-date CA if your other packages have unpatched security issues because you stopped updating.
