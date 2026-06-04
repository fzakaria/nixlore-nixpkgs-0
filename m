From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installIconsHook: init
Date: Thu, 04 Jun 2026 16:26:01 +0000
Message-ID: <527753.c4624120213@nixpkgs.nixlore.dev>
In-Reply-To: <527753@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753#issuecomment-4624120213
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> noodling a thought around about the case where the icons need to be resized/further processed before placement, like I found doing the pixmaps tracking issue, but I've not really fully formed that thought so it may be unrelated.

I have a follow-up PR that adds a separate hook for that. It was originally part of this one, but I think it's best as two separate hooks. This one just for installing, then another one for resampling.
