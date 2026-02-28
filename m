From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation needed for migrating Grafana secret key
Date: Sat, 28 Feb 2026 19:57:15 +0000
Message-ID: <495278.c3977665313@nixpkgs.nixlore.dev>
In-Reply-To: <495278@nixpkgs.nixlore.dev>
References: <495278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495278#issuecomment-3977665313
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The original hard-coded secret key, which is now only available in old commits. I assume users will need that to re-encrypt, so rather than have to dig through the Git history it would be good to have it documented.

I merged an update today with better instructions in both the error-message and the release-notes. In case you haven't seen that already, this is the link: https://grafana.com/docs/grafana/latest/setup-grafana/configure-security/configure-database-encryption/#re-encrypt-data-keys

I think that should answer the question on how to migrate, right?

> How to use the Grafana file provider, as the syntax is kinda gnarly. I assume the option will look like secret_key = "$__file{/run/secrets/grafana/secret_key}"?

I'm not sure what needs to be documented in here.
Most if not every secret option in Grafana references the file-provider docs showing pretty much what you did there, so yes that's how you use it.
