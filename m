From: "fkeglevich" <fkeglevich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gdm: UID mismatch of gdm-greeter-* users due to update
Date: Wed, 24 Jun 2026 14:50:09 +0000
Message-ID: <525919.c4790536293@nixpkgs.nixlore.dev>
In-Reply-To: <525919@nixpkgs.nixlore.dev>
References: <525919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525919#issuecomment-4790536293
X-GitHub-Login: fkeglevich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I upgraded recently and also got the same warnings on every nixos-rebuild, but editing manually in the passwd file fixes it.
