From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: `nix store optimise` breaks wine
Date: Mon, 29 Sep 2025 04:36:16 +0000
Message-ID: <444543.c3344836674@nixpkgs.nixlore.dev>
In-Reply-To: <444543@nixpkgs.nixlore.dev>
References: <444543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444543#issuecomment-3344836674
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would adding or amending a .comment section with the name of each DLL work?

I think it should work.

and FYI this will also be resolved in upstream eventually, quoting from wine-devel:

> From: Alexandre Julliard <julliard () winehq ! org>
> For this specific case, the plan is to get rid of these empty PE files
> and make it possible for mmdevapi to load the appropriate Unix backend
> directly.

Though I don't know what the timeline will be.
