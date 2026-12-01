From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] srtp: enable strictDeps, enable structuredAttrs, modernize
Date: Tue, 01 Dec 2026 14:39:48 +0000
Message-ID: <596073.c7314623898@nixpkgs.nixlore.dev>
In-Reply-To: <596073@nixpkgs.nixlore.dev>
References: <596073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596073#issuecomment-7314623898
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't expect any cross problems (if none existed before) - the most "dangerous" part of this PR is enabling `strictDeps`, but those were always implicitly enabled in cross. But I'll keep an eye on things.
