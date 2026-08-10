From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: replace `map (x: x.attr)` with `catAttrs`
Date: Mon, 10 Aug 2026 16:20:19 +0000
Message-ID: <551152.c5242949073@nixpkgs.nixlore.dev>
In-Reply-To: <551152@nixpkgs.nixlore.dev>
References: <551152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551152#issuecomment-5242949073
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit - anywhere that we now use `catAttrs`, we could partially apply it and save a thunk. Probably only matters for the big ones. Also curious if there's any real-time diff from this PR (I expect not).
