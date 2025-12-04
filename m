From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.52.1 -> 0.52.2
Date: Thu, 04 Dec 2025 13:09:35 +0000
Message-ID: <467721.c3612181172@nixpkgs.nixlore.dev>
In-Reply-To: <467721@nixpkgs.nixlore.dev>
References: <467721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467721#issuecomment-3612181172
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "system has unknown" is normal and doesn't affect anything.

As for the git info, the script that was used to generate that info was deprecated, and now the build systems handle that. Due to a few inconsistencies I've changed the variables' names, but only in CMake, as meson was removed before that.

I already have the commits to fix this, and I'll push them in about ~1h when I get to university.
