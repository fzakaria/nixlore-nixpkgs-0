From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellwerksim: init at 1.0.2
Date: Sun, 29 Nov 2026 21:01:03 +0000
Message-ID: <595215.c7262536099@nixpkgs.nixlore.dev>
In-Reply-To: <595215@nixpkgs.nixlore.dev>
References: <595215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595215#issuecomment-7262536099
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a list of dependencies from the [deb file](https://www.stellwerksim.de/launcher/stellwerksim_1.0.1_amd64.deb), but the sim seems to run perfectly fine without them??? They are all related to either X11 or BSD.

These might just be optional dependencies of Java that are never used, but I'm putting them in for now.
