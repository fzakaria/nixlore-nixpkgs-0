From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 18.24.2 -> 18.24.4
Date: Sat, 31 Oct 2026 06:30:15 +0000
Message-ID: <581064.c6540102938@nixpkgs.nixlore.dev>
In-Reply-To: <581064@nixpkgs.nixlore.dev>
References: <581064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581064#issuecomment-6540102938
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this be backported?

Usually not possible for atuin because they require the very latest rust version, which we don't have on stable. We often merge atuin into staging because even master doesn't always have a suitable rust version.
