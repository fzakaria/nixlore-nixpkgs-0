From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fprintd: Add separate enablePam option to fprintd service
Date: Wed, 24 Jun 2026 04:19:45 +0000
Message-ID: <533026.c4785833694@nixpkgs.nixlore.dev>
In-Reply-To: <533026@nixpkgs.nixlore.dev>
References: <533026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533026#issuecomment-4785833694
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted the mention of the CVE due to lack of mitigations in other Linux distributions. Instead just adds the comments and separate enablePam option, and links to the GitHub issue which does mention the CVE.

Perhaps I could link to https://gitlab.freedesktop.org/libfprint/fprintd/-/work_items/195 too?
