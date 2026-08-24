From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] R updates
Date: Mon, 24 Aug 2026 23:45:44 +0000
Message-ID: <552051.rc3848369355@nixpkgs.nixlore.dev>
In-Reply-To: <552051.rc3827345541@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev> <552051.rc3827345541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051#discussion_r3848369355
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix

I don't really know enough about MacOS sandboxing to figure this one out. I'm leaning towards disabling this specific test on darwin, since it seems to be flaky with the sandbox, what's your opinion?
