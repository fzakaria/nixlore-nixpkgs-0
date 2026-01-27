From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.thumbfast-vanilla-osc: init at 0-unstable-2025-02-04
Date: Tue, 27 Jan 2026 23:50:42 +0000
Message-ID: <484379.r3713984180@nixpkgs.nixlore.dev>
In-Reply-To: <484379@nixpkgs.nixlore.dev>
References: <484379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484379#pullrequestreview-3713984180
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The general patch looks good to me.

I'm not sure about the license though. Maybe it is licened under MPL2.0 like the master branch?

I'd change he commit message to `mpvScripts.thumbfast-vanilla-osc: init at 0-unstable-2025-02-04` and the pname to `thumbfast-vanilla-osc`.
-> The `mpv-` part shouldn't be in the package name and should match the file name.
-> `mpvScripts.` should be prepended to the commit message as this is what you need to prepend in your config to actually use the package.

Have a great day!
