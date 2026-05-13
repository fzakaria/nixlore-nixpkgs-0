From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/homepage-dashboard: Quotes arround environment variable are misinterpreted.
Date: Wed, 13 May 2026 04:07:08 +0000
Message-ID: <490489.c4437168955@nixpkgs.nixlore.dev>
In-Reply-To: <490489@nixpkgs.nixlore.dev>
References: <490489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490489#issuecomment-4437168955
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, wait, they are not. The former could be parsed as a broken object and would cause a syntax error. So the generated YAML seems to be correct.
