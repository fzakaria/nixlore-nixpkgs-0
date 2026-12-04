From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgphoto2, mtools, passt, sane-backends: enable strictDeps
Date: Fri, 04 Dec 2026 20:37:38 +0000
Message-ID: <597400.c7423585018@nixpkgs.nixlore.dev>
In-Reply-To: <597400@nixpkgs.nixlore.dev>
References: <597400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597400#issuecomment-7423585018
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `separateDebugInfo = true` adds these and `nix store make-content-addressed` doesn't replace it with a content-addressed value

edit: related issue:
- #151475
