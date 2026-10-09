From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-control-center: depend on gdm for the org.gnome.login-screen schema
Date: Fri, 09 Oct 2026 09:46:13 +0000
Message-ID: <571973.r5468443629@nixpkgs.nixlore.dev>
In-Reply-To: <571973@nixpkgs.nixlore.dev>
References: <571973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571973#pullrequestreview-5468443629
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `gnome-control-center` builds on `x86_64-linux`
- Verified that fingerprint enrollment and authentication works on both GNOME 50 (`HEAD`) and GNOME 51 (d837f639cba42d06bad0d4688ec7fc10d6624642 cherry-picked onto 86359eee33f768b60e2fc202df68c88153751801 from https://github.com/NixOS/nixpkgs/pull/559510), both tested on `x86_64-linux`
- I also think this is preferable over `services.desktopManager.gnome.sessionPath`, which is considered a last resort

Thanks!

@OptimoSupreme For future PRs and comments, could you keep descriptions short and to the point rather than long LLM-generated text? It’s exhausting to read and slows down reviews.

Reviewed-by: thunze <thunze@users.noreply.github.com>
