From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable ntl threading on darwin
Date: Wed, 15 Jul 2026 22:02:19 +0000
Message-ID: <541155.c4985708111@nixpkgs.nixlore.dev>
In-Reply-To: <541155@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155#issuecomment-4985708111
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first version of the PR scoped the threading=off to the darwin+aarch64 which cannot otherwise build sage. I have not verified how things stand on Linux but can put some work toward that. If the build is OK on Linux we can consider scoping the fix back to darwin.
