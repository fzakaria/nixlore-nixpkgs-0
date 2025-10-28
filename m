From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Nixpkgs GitHub teams should match `lib.teams`
Date: Tue, 28 Oct 2025 17:30:20 +0000
Message-ID: <456365.c3457655205@nixpkgs.nixlore.dev>
In-Reply-To: <456365@nixpkgs.nixlore.dev>
References: <456365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456365#issuecomment-3457655205
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose the team triage permission for Nixpkgs could be dropped, since anyone who is in the maintainer list will inherit it anyway.

No, we'll want to be able to request the team for review, I think.

The team sync logic will sync every team with access to the repo, though, so no matter how you structure it, you'll need an exception for it.
