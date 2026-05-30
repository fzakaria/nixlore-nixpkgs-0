From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gdm: UID mismatch of gdm-greeter-* users due to update
Date: Sat, 30 May 2026 13:49:33 +0000
Message-ID: <525919.c4583008529@nixpkgs.nixlore.dev>
In-Reply-To: <525919@nixpkgs.nixlore.dev>
References: <525919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525919#issuecomment-4583008529
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this warning show up on every run of nixos-rebuild? I guess I never ran into it as I'm using `userborn` instead of `update-users-groups.pl`. 🤔

Dropping `gtk-greeter-1` is intentional, but I didn't realize changing the UID for `gtk-greeter-{2..5}` would cause an issue tbh, so it might defacto be off by one, but the PR shows my original intention of using 5 sequential UIDs for 5 users.
