From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Mon, 03 Aug 2026 22:47:15 +0000
Message-ID: <495303.c5172550729@nixpkgs.nixlore.dev>
In-Reply-To: <495303@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#issuecomment-5172550729
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to reopen this PR because I don’t see it as competing at all with the Vars initiative. If anything, the contract is downstream of Vars. Vars is about how to generate a secret and how to pass it to services while the contract was how services should advertise they want a secret in a file.
