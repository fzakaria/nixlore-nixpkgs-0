From: "Shiven0504" <Shiven0504@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: gradle fetchDeps overriding url
Date: Sun, 22 Mar 2026 16:20:27 +0000
Message-ID: <501643.c4106536731@nixpkgs.nixlore.dev>
In-Reply-To: <501643@nixpkgs.nixlore.dev>
References: <501643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501643#issuecomment-4106536731
X-GitHub-Login: Shiven0504
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case a url needs to be completely skipped, the user would still need to patch the build script separately. I can update the docs to clarify this and remove the `removeAttrs` example at lines 157-164 since you pointed out removing it wont stop Gradle from trying to fetch it

And if you want the url to redirect to a different file/url, I'd need to look into whether mitm-cache supports that
