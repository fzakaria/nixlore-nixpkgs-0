From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Fri, 20 Nov 2026 02:32:47 +0000
Message-ID: <573155.c7028513004@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#issuecomment-7028513004
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DerGuteMoritz could you change the target branch to staging?  The plan is to target staging for egg updates in the future as discussed here: https://github.com/NixOS/nixpkgs/pull/587760#issuecomment-6910339552.

We should keep it based on an old version of master (that's already been merged to staging), as it is now, so you don't need to rebase or push anything.
