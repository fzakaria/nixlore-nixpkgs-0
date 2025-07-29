From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{beta,devedition}-unwrapped: 141.0b9 -> 142.0b3
Date: Tue, 29 Jul 2025 20:12:36 +0000
Message-ID: <428458.c3133909696@nixpkgs.nixlore.dev>
In-Reply-To: <428458@nixpkgs.nixlore.dev>
References: <428458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428458#issuecomment-3133909696
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could stub out the function in a smarter way than patching, but getting a notification when they switch to a new major version seems legitimately useful.

Right on. [Over here](https://github.com/NixOS/nixpkgs/pull/429410#discussion_r2240791954), I made a suggestion to do just that (replace the requirement with `*.0`, so we hear about major version bumps but not minor ones).
