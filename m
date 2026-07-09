From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean4: pin cmake deps via cmake-content.json; add updateScript
Date: Thu, 09 Jul 2026 10:24:22 +0000
Message-ID: <537536.c4924051658@nixpkgs.nixlore.dev>
In-Reply-To: <537536@nixpkgs.nixlore.dev>
References: <537536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537536#issuecomment-4924051658
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is lean supoosed to fail at some point if stuff goes out of sync?

I think not.  Specifically for mimalloc, IIRC if you fetch the wrong version it's possible everything builds fine but you get worse performance than if you had the right version (which is the reason to use their pinned version rather than nixpkgs' version).
