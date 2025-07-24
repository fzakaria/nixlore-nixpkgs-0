From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: compare eval consistency and performance between Lix / Nix versions
Date: Thu, 24 Jul 2025 17:49:27 +0000
Message-ID: <427724.c3114333257@nixpkgs.nixlore.dev>
In-Reply-To: <427724@nixpkgs.nixlore.dev>
References: <427724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427724#issuecomment-3114333257
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty sure this is just measuring noise of nix_2_29 and the `--argstr nix` is ignored? Am I missing something?

That would be a very good explanation. I *did* confirm that the attributes I had set up were working locally, it was downloading different lix versions from cache. Maybe I made a mistake when hooking things up in the workflow file.

In this case, we'd now have a good idea of how noisy this is :D
