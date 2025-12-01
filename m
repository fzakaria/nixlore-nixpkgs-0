From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Mon, 01 Dec 2025 13:38:41 +0000
Message-ID: <428084.c3596597320@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-3596597320
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think one relevant todo to add here would be providing a transition path so services could be ported in a way the 'legacy module' interface would become a wrapper over the portable service module, e.g. `options.services.ghostunnel = pkgs.ghostunnel.services.default;`.

edit: a PR on this had since been opened at #475372
