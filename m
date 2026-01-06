From: "KneeCapStealer" <KneeCapStealer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Unstable "Switch Inhibitor" Failure
Date: Tue, 06 Jan 2026 20:11:00 +0000
Message-ID: <477507.c3716146450@nixpkgs.nixlore.dev>
In-Reply-To: <477507@nixpkgs.nixlore.dev>
References: <477507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477507#issuecomment-3716146450
X-GitHub-Login: KneeCapStealer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great thank you for the info. How do I do the env var? Do I put it into the command or into my configuration.nix?

If you havn't figured it out yet, you just put it behind the command: `NIXOS_NO_CHECK=1 nixos-rebuild switch`

edit: Nope that doesn't work for some reason...
