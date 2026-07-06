From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-render-docs: extend admonition support
Date: Mon, 06 Jul 2026 09:05:34 +0000
Message-ID: <538502.c4890985843@nixpkgs.nixlore.dev>
In-Reply-To: <538502@nixpkgs.nixlore.dev>
References: <538502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538502#issuecomment-4890985843
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. Can we guard the `--gfm-admonitions` behind an argpase flag?
I don't want the gfm syntax to make its ways into .md source files in nixpkgs yet, until there is a decision about the syntax direction. If we decide against it, that would become an unnecessary migration.

We have the next documentation team meeting on Wednesday, I'll add it to the agenda.

Otherwise this looks fine to me.
