From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libuv: enable strictDeps, enable structuredAttrs, clean up
Date: Sat, 15 Aug 2026 13:07:24 +0000
Message-ID: <551857.c5302368454@nixpkgs.nixlore.dev>
In-Reply-To: <551857@nixpkgs.nixlore.dev>
References: <551857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551857#issuecomment-5302368454
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it seems `separateDebugInfo` was the culprit for the CA change - if I disable that the CA hash doesn't change.
