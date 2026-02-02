From: "eriedaberrie" <eriedaberrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncyomi: 1.1.2 -> 1.1.4
Date: Mon, 02 Feb 2026 06:12:20 +0000
Message-ID: <485200.r3737490138@nixpkgs.nixlore.dev>
In-Reply-To: <485200@nixpkgs.nixlore.dev>
References: <485200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485200#pullrequestreview-3737490138
X-GitHub-Login: eriedaberrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This derivation was created before #390220, hence the `rec` and the incredibly hacky esbuild version overriding; refactoring it to be more modern/extensible is definitely a welcome change. Outside of the scope of this PR: from what I can tell (running a quick grep for `esbuild.override`) there are still a decent number of packages overriding esbuild in this manner, I guess can also be updated at some point.

Reviewed-by: eriedaberrie <eriedaberrie@users.noreply.github.com>
