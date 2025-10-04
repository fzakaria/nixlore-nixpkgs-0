From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class GitHub team support for review requests
Date: Sat, 04 Oct 2025 16:41:35 +0000
Message-ID: <447514.c3368403002@nixpkgs.nixlore.dev>
In-Reply-To: <447514@nixpkgs.nixlore.dev>
References: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3368403002
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really like the idea of making the github side of declaring the teams isn't the whole goal of nix is to be declarative?

Declarative doesn't need to mean that the "declarative source code" is the source of truth. My proposal includes syncing back the changes to the nix code in the repo, so it still is "declarative", in a sense. The only difference is how you are able to *change* that code. Are you putting up a Pull Request or making a change via GitHub Teams UI?

Neither the PR nor the Teams UI are declarative in itself - but they are just a means to *change the code*.
