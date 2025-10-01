From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 6.16 -> 6.17
Date: Wed, 01 Oct 2025 10:18:15 +0000
Message-ID: <447500.c3355667686@nixpkgs.nixlore.dev>
In-Reply-To: <447500@nixpkgs.nixlore.dev>
References: <447500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447500#issuecomment-3355667686
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the darwin runners have problems and are not completing their jobs. The job to run the status check only runs when all others have completed.

https://www.githubstatus.com/incidents/071h21gptcp0

Edit: Aka, this will require just some more waiting until that is resolved and should then turn green.
