From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.mkTmuxPlugin: enable strictDeps
Date: Fri, 06 Feb 2026 04:57:17 +0000
Message-ID: <484230.r3760782258@nixpkgs.nixlore.dev>
In-Reply-To: <484230@nixpkgs.nixlore.dev>
References: <484230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484230#pullrequestreview-3760782258
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Generally, if `strictDeps = true` causes an issue it will most often be a build failure from my limited experience. If there are massive issues, this can always be reverted, but looking at the definition of `mkTmuxPlugin`, it doesn't look like it's _possible_ to add more `buildInputs` or `nativeBuildInputs`, so this should be very safe.

Reviewed-by: Pandapip1 <Pandapip1@users.noreply.github.com>
