From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edid-generator: use structuredAttrs instead of passAsFile
Date: Wed, 11 Mar 2026 10:14:07 +0000
Message-ID: <498576.c4038046887@nixpkgs.nixlore.dev>
In-Reply-To: <498576@nixpkgs.nixlore.dev>
References: <498576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498576#issuecomment-4038046887
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`passAsFile` doesn't work with `__structuredAttrs`, so this is part of https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-3651221292 to pave the way for enabling `__structuredAttrs` by default everywhere.
