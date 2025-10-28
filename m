From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix eval
Date: Tue, 28 Oct 2025 17:27:10 +0000
Message-ID: <456501.c3457641501@nixpkgs.nixlore.dev>
In-Reply-To: <456501@nixpkgs.nixlore.dev>
References: <456501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456501#issuecomment-3457641501
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These *are* caught by CI - see the hydra link above. Unfortunately we have no way of running Eval for all NixOS tests in every PR. This Eval takes a full hour on hydra, which has much more powerful machines than GHA. So these kinds of things... can essentially only be found out on hydra.

However, with structured aliases and a proper deprecation period, these might be caught earlier via warnings. Not guaranteed, but our chances will at least be a bit higher.
