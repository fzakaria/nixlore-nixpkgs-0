From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Thu, 10 Dec 2026 03:41:01 +0000
Message-ID: <597271.c7574179884@nixpkgs.nixlore.dev>
In-Reply-To: <597271@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#issuecomment-7574179884
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This technically has some breaking stuff, so I do think that release notes are needed.
> 
> Ok, I added a release note. Out of curiosity though, what do you think is breaking?

It's small stuff, like keyFile worked as a path literal before. It shouldn't affect anyone, but better to be safe than sorry.

> Also, what's your opinion on backporting vs targeting https://github.com/NixOS/nixpkgs/pull/576264 at the stable branch?
Especially since the old experimental matrix rtc API is going to be replaced by the now-accepted new API, I may have to backport the breaking package update to keep it working (hopefully within policy) and then the new module should likely follow.

It's probably "more correct" to backport fixes, but it will be annoying enough I'm fine if you want to backport this one.
