From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/keycloak: update with better systemd-creds support via ImportCredential
Date: Fri, 30 Jan 2026 03:21:50 +0000
Message-ID: <481753.c3821593567@nixpkgs.nixlore.dev>
In-Reply-To: <481753@nixpkgs.nixlore.dev>
References: <481753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481753#issuecomment-3821593567
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other thing (besides sharing credentials) than can be problematic in general (not necessarily for `keycloak`) when not having an option for setting the credential name, is that then there's may be no longer a proper place to document the credential, eg. its use or format. Possibly putting more burden on users to discover and understand the credential, like by going to the software's documentation (if any), or in the case of credentials specific to NixOS to find it, likely buried in some more general option.
WDYT?
