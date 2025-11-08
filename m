From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odamex: 0.9.5 -> 11.1.1; add eljamm to maintainers
Date: Sat, 08 Nov 2025 13:22:20 +0000
Message-ID: <459626.r3438351321@nixpkgs.nixlore.dev>
In-Reply-To: <459626@nixpkgs.nixlore.dev>
References: <459626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459626#pullrequestreview-3438351321
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you so much for doing this! Also closes https://github.com/NixOS/nixpkgs/issues/330272

I do get this crash on `odalaunch`, but it's probably something I'm doing in my config.

```
(odalaunch:154509): GLib-GIO-ERROR **: 07:11:24.223: No GSettings schemas are installed on the system
Trace/breakpoint trap      (core dumped) odalaunch
```

The Flatpak version works.

`odasrv` can't find IWADs, but the Flatpak version does the same thing.

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
