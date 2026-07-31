From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nginxModules: upgrade to derivations
Date: Fri, 31 Jul 2026 18:55:56 +0000
Message-ID: <545717.c5146440440@nixpkgs.nixlore.dev>
In-Reply-To: <545717@nixpkgs.nixlore.dev>
References: <545717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545717#issuecomment-5146440440
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The following nginx builds are still broken:

I'm not here to fix things that were broken before. I'm here to make things more maintainable going forward.

Building `set-misc` requires `develkit`, the rest is broken on master. Why? Because this is some years old, outdated garbage.


I will be looking at how we can get njs working again tonight.
