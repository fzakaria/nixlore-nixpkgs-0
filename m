From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Sun, 06 Sep 2026 03:38:34 +0000
Message-ID: <536538.c5556672878@nixpkgs.nixlore.dev>
In-Reply-To: <536538@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#issuecomment-5556672878
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR seems incomplete.

1. I got an eval error about migrating my config. Fine, but there's nothing in the release notes to tell me what to use instead (and search.nixos.org hasn't yet updated to the new revision to show the new examples). I worked it out easily enough.
2. Having gotten past that, it's incomplete even within the nixpkgs monorepo:

       Failed assertions:
       - The option definition `services.journald.extraConfig' in `/nix/store/zyag7kpddbmjpl5l23n3nqc6a4hcl5pq-source/nixos/modules/virtualisation/nixos-containers.nix' no longer has any effect; please remove it.
       Use services.journald.settings.Journal instead.
