From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/phpfpm: add support for LoadCredential
Date: Wed, 01 Oct 2025 11:30:12 +0000
Message-ID: <442340.c3355892809@nixpkgs.nixlore.dev>
In-Reply-To: <442340@nixpkgs.nixlore.dev>
References: <442340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442340#issuecomment-3355892809
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you can't just give the needed ownership to the secrets instead? this is misleading on a couple levels

No, I'm pretty sure that credentials use the permissions of the main process (which is sensible IMHO).

> why are we still running the master process as root? do we still have a concrete reason to do so? nixos already cheats here by running each pool as it's own process - maybe the socket path is the problem?

Do you remember what the reason was (I remember you putting a lot of work into this).

But if this is something we can change, then yeah, I'm all for it.
