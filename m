From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: add support for removing target config
Date: Fri, 01 Aug 2025 20:20:01 +0000
Message-ID: <429770.c3145676181@nixpkgs.nixlore.dev>
In-Reply-To: <429770@nixpkgs.nixlore.dev>
References: <429770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429770#issuecomment-3145676181
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually do think this PR is a reasonably good idea. I'd even suggest we take it further and make it the default of buildMix to remove a library's config unless appConfigPath is set.
