From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable ntl threading on darwin
Date: Thu, 16 Jul 2026 18:18:03 +0000
Message-ID: <541155.c4995196353@nixpkgs.nixlore.dev>
In-Reply-To: <541155@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155#issuecomment-4995196353
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The first version of the PR scoped the threading=off to the darwin+aarch64 which cannot otherwise build sage. I have not verified how things stand on Linux but can put some work toward that. If the build is OK on Linux we can consider scoping the fix back to darwin.

Sage currently builds on x86-64_linux. If you're OK with scoping the fix to Darwin, I don't think you need to test it on x86_64-linux.
