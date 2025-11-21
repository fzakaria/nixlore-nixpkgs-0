From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vte: restore lightweight shell integration, build without app; nixos/gdm: generate users
Date: Fri, 21 Nov 2025 18:26:37 +0000
Message-ID: <463526.c3564168965@nixpkgs.nixlore.dev>
In-Reply-To: <463526@nixpkgs.nixlore.dev>
References: <463526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463526#issuecomment-3564168965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because it was relatively big, had no justification in the commit message and seemed unrelated to the issue at hand?

It is only big because it changes indentation and moves a few things around because you cannot define multiple options like ``user.users =`` at the same level. It reduces the copy paste of the same thing and also fell out of the gnome 49 update.
