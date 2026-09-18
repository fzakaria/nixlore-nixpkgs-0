From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: Unity 6000.6+ crashes on project open ( shader compiler can't find libtinfo.so.6 )
Date: Fri, 18 Sep 2026 21:23:14 +0000
Message-ID: <561247.c5736351994@nixpkgs.nixlore.dev>
In-Reply-To: <561247@nixpkgs.nixlore.dev>
References: <561247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561247#issuecomment-5736351994
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ever since https://github.com/NixOS/nixpkgs/commit/7014f869474850e8e8a43db61aa8566215f9a1a6, `buildFHSEnv` no longer sets `LD_LIBRARY_PATH` (the commit called it a "hack").

Is there a more fundamental solution that doesn't make use of `LD_LIBRARY_PATH`?
