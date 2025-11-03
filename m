From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/merge: fix with deleted users
Date: Mon, 03 Nov 2025 11:17:50 +0000
Message-ID: <458074.c3480015208@nixpkgs.nixlore.dev>
In-Reply-To: <458074@nixpkgs.nixlore.dev>
References: <458074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458074#issuecomment-3480015208
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed one more edge-case where a user could post a merge comment and then delete their account - this would also break the bot.
