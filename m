From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Wed, 22 Jul 2026 20:21:17 +0000
Message-ID: <537215.c5051066617@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5051066617
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up: the non-FHS variant has now been in daily use here — multiple Cowork VM sessions against fresh directories, working first try every time.

@minegameYTB I'd be glad to **co-maintain** this package. Concretely: I follow the upstream apt repo daily (automated version sentinel on my box) and can test every bump on x86_64-linux — including the Cowork VM path — on NixOS 26.05 / GNOME Wayland / NVIDIA. If you're open to it, I'll push a `maintainers: add ooonea` commit to this branch (or open it as a tiny separate PR) so you can list me in `meta.maintainers` alongside yourself.
