From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] spandsp: backport additional memory safety fix
Date: Thu, 06 Nov 2025 16:02:34 +0000
Message-ID: <459116.c3498050675@nixpkgs.nixlore.dev>
In-Reply-To: <459116@nixpkgs.nixlore.dev>
References: <459116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459116#issuecomment-3498050675
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's everything that depends on gstreamer-plugins-bad via gtk isn't it?

Its ~2k linux rebuilds total. It goes `spandsp` -> `gst bad` -> `{gtk4 (~1k), webkitgtk (~400), qtmultimedia (~600)}`
