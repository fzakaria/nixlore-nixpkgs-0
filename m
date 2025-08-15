From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arashi: init at 25.08.3
Date: Fri, 15 Aug 2025 17:23:58 +0000
Message-ID: <433774.c3192243339@nixpkgs.nixlore.dev>
In-Reply-To: <433774@nixpkgs.nixlore.dev>
References: <433774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433774#issuecomment-3192243339
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost there! Your own two commits now are correct. But you accidentally touched 4 other commits in your rebase. This means they now show up as other commits in this PR (you can see 6 commits now in the commits tab).

You'll need to do another interactive rebase and just drop these 4 commits that are not yours and then force push again.
