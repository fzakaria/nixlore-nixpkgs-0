From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gdm: UID mismatch of gdm-greeter-* users due to update
Date: Sat, 30 May 2026 14:01:04 +0000
Message-ID: <525919.c4583034069@nixpkgs.nixlore.dev>
In-Reply-To: <525919@nixpkgs.nixlore.dev>
References: <525919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525919#issuecomment-4583034069
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's unfortunate, I'm sure some people already have the newer UIDs as well, so changing it back would throw this warning for recent installations of GDM 😵‍💫

The UIDs shouldn't matter AFAIK since gdm will use the hard-coded usernames rather than hard-coded UIDs, so maybe this requires a one-time manual intervention.

> Also, 2-5 is 4 users, btw 🙂

to be clear, I meant the sequence of `60578` -> `60582` for `gdm-greeter` -> `gdm-greeter-5`
