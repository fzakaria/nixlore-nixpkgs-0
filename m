From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] symlinkJoin: to extendMkDerivation, enable finalAttrs
Date: Tue, 10 Feb 2026 23:34:59 +0000
Message-ID: <489233.c3881288889@nixpkgs.nixlore.dev>
In-Reply-To: <489233@nixpkgs.nixlore.dev>
References: <489233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489233#issuecomment-3881288889
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not directly related, but the usage of `passAsFile` in `symlinkJoin` was an issue for me when using structuredAttrs. I have a local fix to get around it that I could presumably rebase onto these changes, but since you're reworking this anyway: do you have an opinion on how to best get rid of the remaining `passAsFile` in this derivation?
