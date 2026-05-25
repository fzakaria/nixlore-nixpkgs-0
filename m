From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: route warnings through handleEvalIssue
Date: Mon, 25 May 2026 13:34:33 +0000
Message-ID: <523892.rc3298436498@nixpkgs.nixlore.dev>
In-Reply-To: <523892.patch.1a5c5140787f@nixpkgs.nixlore.dev>
References: <523892@nixpkgs.nixlore.dev> <523892.patch.1a5c5140787f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523892#discussion_r3298436498
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/problems/cases/handleEvalIssue-warning/default.nix b/pkgs/test/problems/cases/handleEvalIssue-warning/default.nix
> @@ -0,0 +1,19 @@
> +{

This doesn't appear to be hooked up anywhere?

Edit: Ah, never mind, I see it's using the existing framework.
