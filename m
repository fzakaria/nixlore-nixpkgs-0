From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-unwrapped: 4.10.3 -> 4.10.5
Date: Mon, 23 Feb 2026 13:40:19 +0000
Message-ID: <493320.c3944851074@nixpkgs.nixlore.dev>
In-Reply-To: <493320@nixpkgs.nixlore.dev>
References: <493320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493320#issuecomment-3944851074
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rebmit I could not get cinny-desktop to build using the new version (even with `NIXPKGS_ALLOW_BROKEN=1 NIXPKGS_ALLOW_INSECURE=1`), because of (new) dependencies on javascriptcore and libsoup-2.4. This was my diff: (now that I think of it libsoup_2_4 shouldn't even be in `buildInputs`, but rather in `nativeBuildInputs`, but I didn't follow through with fixing the builds because of all warnings because of multiple CVEs)

That's why `cinny-desktop` is marked as broken on linux (not affecting darwin, though). It will require a later upstream fix.

I will update `cinny-desktop` to 4.10.5 later in https://github.com/NixOS/nixpkgs/pull/492738, and may cherry-pick this pr.
