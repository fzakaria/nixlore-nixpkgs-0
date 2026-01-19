From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `dotnetCorePackages.sdk_9_0-source` since Y2026 #479348
Date: Mon, 19 Jan 2026 17:59:32 +0000
Message-ID: <481603.c3769567076@nixpkgs.nixlore.dev>
In-Reply-To: <481603@nixpkgs.nixlore.dev>
References: <481603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481603#issuecomment-3769567076
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's correct, we currently bootstrap with microsoft binary builds to build stage 0 and then build stage 1 with stage 0, and that's `dotnetCorePackages.sdk_9_0-source`.

In theory we could bootstrap with previous nixpkgs builds (which is what other distros would do), but we'd have to upload tarballs for each release or something like that.
