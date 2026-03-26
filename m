From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Thu, 26 Mar 2026 11:11:12 +0000
Message-ID: <442904.c4133708792@nixpkgs.nixlore.dev>
In-Reply-To: <442904@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#issuecomment-4133708792
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been testing this PR for a few weeks, and the usability story isn't great.
>
> App-profiles are based on paths by default, so every time you rebuild you lose your settings.
>
> You can change this to a regex, and match with `/nix/store/.+<program-name>.+/bin/<program-name>` or something like that. But you have to do this manually. Of course anyone can then build a derivation that pretends to be any of these programs and then get their firewall rules.
>
> We're running into the same kind of issues as we do with SELinux here... How can these daemons know which programs in the nix store are upgraded other binaries?
>
> It does seem to be working well though. The only packaging related issue I've seen is that the flag icons don't seem to load, but this is not a big deal

How can it be improved?
