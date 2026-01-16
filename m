From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Fri, 16 Jan 2026 00:43:18 +0000
Message-ID: <475836.c3757543472@nixpkgs.nixlore.dev>
In-Reply-To: <475836@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#issuecomment-3757543472
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that systemd also added `ImportCredential` stanza quite some versions ago which does both encrypted and unencrypted credentials with one setting. Doing this all at the nix level all still feels  very complicated to me.

If we want to generically support both encrypted and unencrypted credentials I think the change we actually want for keycloak is `s/LoadCredential/ImportCredential` ? It's a single line change.
