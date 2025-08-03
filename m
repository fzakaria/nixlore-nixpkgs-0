From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] orca-slicer, wxGTK31: remove dependency on libsoup2
Date: Sun, 03 Aug 2025 16:20:52 +0000
Message-ID: <430171.c3148529629@nixpkgs.nixlore.dev>
In-Reply-To: <430171@nixpkgs.nixlore.dev>
References: <430171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430171#issuecomment-3148529629
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like orca-slicer [shells out to `locale -a` to handle this case](https://github.com/prusa3d/PrusaSlicer/blob/master/src/slic3r/GUI/GUI_App.cpp#L2365C23-L2365C29), and if that command fails, it silently does nothing. I don't know Nix, but is it possible to add the `locale` command to orca-slicer's `PATH`?
