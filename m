From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ci: automatically close r-ryantm pull requests for already dropped packages
Date: Thu, 06 Nov 2025 07:50:57 +0000
Message-ID: <459057.c3495627733@nixpkgs.nixlore.dev>
In-Reply-To: <459057@nixpkgs.nixlore.dev>
References: <459057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459057#issuecomment-3495627733
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'd need to be able to detect the "type" of change a PR includes first, reliabily: We should not close PRs that `init` a certain package, but only those which change it.
