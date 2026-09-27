From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonotic: add Darwin app bundle support
Date: Sun, 27 Sep 2026 07:08:53 +0000
Message-ID: <521771.c5853655090@nixpkgs.nixlore.dev>
In-Reply-To: <521771@nixpkgs.nixlore.dev>
References: <521771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521771#issuecomment-5853655090
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of quick requests: could you please move xonotic to by-name using git mv in a separate commit before the refactor? This hopefully keeps the Git history intact as a rename instead of a deletion for the `default.nix`. We'll also need to set `__structuredAttrs = true;`
