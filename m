From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support/vm: enable structuredAttrs for runInLinuxVM broke VMtesting
Date: Fri, 24 Apr 2026 10:52:14 +0000
Message-ID: <505925.c4312607933@nixpkgs.nixlore.dev>
In-Reply-To: <505925@nixpkgs.nixlore.dev>
References: <505925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505925#issuecomment-4312607933
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically, it is not necessary for `$debs` to be an (exported) environment variable - the problem is that with `__structuredAttrs` enabled it could not be implicitly converted to a bash-compatible variable, otherwise it would still be available where necessary anyway.
