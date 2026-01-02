From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zfp with cuda, a dependency of freecad
Date: Fri, 02 Jan 2026 22:25:12 +0000
Message-ID: <475536.c3706340310@nixpkgs.nixlore.dev>
In-Reply-To: <475536@nixpkgs.nixlore.dev>
References: <475536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475536#issuecomment-3706340310
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not since it will implicitly pull in gcc14, and raises compatibility concerns. I opened a ticket upstream about it.
