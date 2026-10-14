From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shipwright: 9.2.3 -> 9.3.0, fix darwin
Date: Wed, 14 Oct 2026 09:22:16 +0000
Message-ID: <571564.c6165121825@nixpkgs.nixlore.dev>
In-Reply-To: <571564@nixpkgs.nixlore.dev>
References: <571564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571564#issuecomment-6165121825
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qubitnano Thanks for picking up the fix! Small thing: the AI policy wants the `Assisted-by` trailer to include the model name and version, so could you amend it to `Assisted-by: Claude Code (Claude Sonnet 5.5)`? 

I've also kicked off a nixpkgs-review-gha run to validate it: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/38541649708. Once both are in, happy to approve and merge.
