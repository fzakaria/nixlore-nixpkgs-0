From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symlinkJoin: support `__structuredAttrs`
Date: Thu, 16 Apr 2026 09:19:33 +0000
Message-ID: <510526.c4258837939@nixpkgs.nixlore.dev>
In-Reply-To: <510526@nixpkgs.nixlore.dev>
References: <510526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510526#issuecomment-4258837939
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're going to have a rebuild anyway: do you think `__structuredAttrs = true;` could be set on the derivation, obviating the need for the build-time check? That is where we are going anyway.
