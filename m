From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lldap: password set in environmentFile is ignored
Date: Mon, 19 Jan 2026 20:18:51 +0000
Message-ID: <481049.c3769989477@nixpkgs.nixlore.dev>
In-Reply-To: <481049@nixpkgs.nixlore.dev>
References: <481049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481049#issuecomment-3769989477
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figuring out what's in the environment file cannot work in all cases at evaluation time but that's when we generate the error. Maybe we can leave it as an error but put in the documentation which user and group the file must belong to?

Btw I don't have a strong opinion on if this needs to be an error or a warning. I'd say this should probably be an error though because LLDAP _will_ fail if the user does not setup a password for the admin user. A warning is more for optional stuff.
