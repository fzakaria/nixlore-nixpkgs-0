From: "LorenzBischof" <LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: improve handling of dropped default value for `settings.secret_key`
Date: Mon, 23 Feb 2026 14:30:46 +0000
Message-ID: <492770.c3945103726@nixpkgs.nixlore.dev>
In-Reply-To: <492770@nixpkgs.nixlore.dev>
References: <492770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492770#issuecomment-3945103726
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might also make sense to reference the file provider in the error message? The option description could easily be missed (?)

As far as I can tell the link in the release notes and error does not really provide any real information. How do we generate the key etc...

An example with the file provider might also make sense, so that the user does not have to open the Grafana docs for such a common config.
