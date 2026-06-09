From: "beanscg" <beanscg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-buildx: docker cannot locate docker-buildx binary
Date: Tue, 09 Jun 2026 18:37:45 +0000
Message-ID: <497647.c4662875327@nixpkgs.nixlore.dev>
In-Reply-To: <497647@nixpkgs.nixlore.dev>
References: <497647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497647#issuecomment-4662875327
X-GitHub-Login: beanscg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bean Labs took a public-source pass on this issue.

The narrowest useful next step looks like: plugin path/package note

Public evidence checked:
- pkgs/applications/
- pkgs/by-name/

A good acceptance check would be a narrow public change that directly exercises the issue's reported boundary.

No PR opened from this pass.
