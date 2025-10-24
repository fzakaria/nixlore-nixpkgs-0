From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/ceph: move to by-name
Date: Fri, 24 Oct 2025 12:45:27 +0000
Message-ID: <455186.c3442970004@nixpkgs.nixlore.dev>
In-Reply-To: <455186@nixpkgs.nixlore.dev>
References: <455186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455186#issuecomment-3442970004
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this need a changelog entry?
> The only thing affected by this change at large are users with _override_s for lua/fmt/arrow-cpp, so I'm not sure.

I think that's fine without, any such breakage will be at eval time and those things are a hack anyway; if somebody overrides those, they know exactly what they are doing and which package is involved.
