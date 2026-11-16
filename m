From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pulumi-bin: 3.268.0 -> 3.279.0, add updateScript
Date: Mon, 16 Nov 2026 10:52:12 +0000
Message-ID: <560914.c6914371048@nixpkgs.nixlore.dev>
In-Reply-To: <560914@nixpkgs.nixlore.dev>
References: <560914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560914#issuecomment-6914371048
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@me-and , thanks for the review! I've split this up as you suggested:

1. drop equinix-metal
2. switch update.sh to the registry, no gh needed
3. add passthru.updateScript
4. release note for 26.11
5. 3.268.0 -> 3.276.0, a plain run of the new script

The registry has caught up since I wrote the description. The only downgrade left is wavefront (3.1.12 -> 3.1.9), and the bump commit message explains it. alicloud also goes up a major version, to 4.0.1. I've updated the description to match.
