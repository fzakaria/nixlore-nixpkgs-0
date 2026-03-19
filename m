From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.11] jackett: 0.22.2390 -> 0.24.1066
Date: Thu, 19 Mar 2026 16:04:24 +0000
Message-ID: <478956.c4091285612@nixpkgs.nixlore.dev>
In-Reply-To: <478956@nixpkgs.nixlore.dev>
References: <478956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478956#issuecomment-4091285612
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sarahec Do you think it is OK to backport this ?

1. It's not a critical security fix
2. It's a major version change
3. It's unknowable whether this causes backwards-incompatible changes due to its continuous release strategy.
4. The blast radius is fairly large as you'll need to backport the updated .net as well.

It's a small change that could cause a large number of packages to break (potentially) and/or rebuild. 

People who use -stable do so because they need their system to remain consistent and/or need to vet the software before it's put in use. Anybody using this likely lives on -unstable.
