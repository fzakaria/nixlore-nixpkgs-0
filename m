From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: 0.28.6 -> 0.29.2
Date: Mon, 16 Nov 2026 23:43:42 +0000
Message-ID: <589181.c6932837544@nixpkgs.nixlore.dev>
In-Reply-To: <589181@nixpkgs.nixlore.dev>
References: <589181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589181#issuecomment-6932837544
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The X/libGL/Wayland libraries are needed at runtime for the UI to work as they need to be linked for runtime use, and they have turned out to be needed in the build phase too. I need some time to build and test the package, but on the note of `wrapGAppsHook3` handling also the work of `patchelf` I can sort of believe, given the note of
> They work in conjunction with other setup hooks that populate environment variables, and will then wrap all executables in bin and libexec directories using said variables.

in the associated documentation. I will test in a few.
