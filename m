From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Prevent accidentally removing attrs without alias
Date: Fri, 05 Sep 2025 18:51:29 +0000
Message-ID: <440457.c3259416951@nixpkgs.nixlore.dev>
In-Reply-To: <440457@nixpkgs.nixlore.dev>
References: <440457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440457#issuecomment-3259416951
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and disallow transition between the regular attribute to removed states.

I'd argue that this couldn't be a hard fail, there are surely cases where removing an attribute entirely and immediately should be considered OK.
