From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd/firefox: NixOS is bad at handling various memory overload situations; should be fixed in firefox, systemd and maybe other browsers; upstream bugs apply.
Date: Thu, 21 Aug 2025 14:41:14 +0000
Message-ID: <435587.c3210894723@nixpkgs.nixlore.dev>
In-Reply-To: <435587@nixpkgs.nixlore.dev>
References: <435587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435587#issuecomment-3210894723
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your launcher likely doesn't start apps in dedicated cgroups, which means you have one big cgroup that gets killed when using oomd.
