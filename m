From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] by-name-overlay: enable `structuredAttrs`, `strictDeps` and `parallelBuilding` for some directories
Date: Mon, 26 Jan 2026 18:51:12 +0000
Message-ID: <483445.c3801170528@nixpkgs.nixlore.dev>
In-Reply-To: <483445@nixpkgs.nixlore.dev>
References: <483445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483445#issuecomment-3801170528
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-vet seems like the right tool to use for this kind of thing. e.g. https://github.com/NixOS/nixpkgs-vet/issues/172 or a rule like "once a derivation has strictDeps set, don't allow it to be unset".
