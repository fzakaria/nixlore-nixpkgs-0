From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: fix build with boost 1.89
Date: Fri, 20 Feb 2026 09:16:45 +0000
Message-ID: <492238.c3932591481@nixpkgs.nixlore.dev>
In-Reply-To: <492238@nixpkgs.nixlore.dev>
References: <492238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492238#issuecomment-3932591481
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The patch should be applied to liblas rather than vtk, see https://gitlab.archlinux.org/archlinux/packaging/packages/liblas/-/blob/main/boost-1.89.patch?ref_type=heads

I'm not sure that patch to liblas is sufficient. vtk stills fails to configure complaining about not finding Boost.System.
