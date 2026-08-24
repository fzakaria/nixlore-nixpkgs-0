From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-desktop: expose OpenGL driver path to thumbnail sandbox
Date: Mon, 24 Aug 2026 23:48:35 +0000
Message-ID: <547115.r5013623503@nixpkgs.nixlore.dev>
In-Reply-To: <547115@nixpkgs.nixlore.dev>
References: <547115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547115#pullrequestreview-5013623503
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Right. If we assume it's safe, I also don't see a reason not to use it. This should be fine then.

- Diff LGTM
- Verified that `gnome-desktop` builds on `x86_64-linux`
- Verified that thumbnailing using f3d didn't work before this change and now does on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
