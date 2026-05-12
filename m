From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] requireFile: set `unfree` license by default
Date: Tue, 12 May 2026 13:52:15 +0000
Message-ID: <515536.c4431185353@nixpkgs.nixlore.dev>
In-Reply-To: <515536@nixpkgs.nixlore.dev>
References: <515536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515536#issuecomment-4431185353
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understood Hydra correctly it will still end up building most of them, as some derivations that do not have `hydraPlatforms = [ ]` set depend on them and thus they still end up in the build graph just not explicit.
