From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libhsts: fix build with gettext 0.25.0, adopt; wget2: fix build with gettext 0.25.0
Date: Mon, 04 Aug 2025 16:58:24 +0000
Message-ID: <429170.c3151575939@nixpkgs.nixlore.dev>
In-Reply-To: <429170@nixpkgs.nixlore.dev>
References: <429170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429170#issuecomment-3151575939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> chomium is updating very frequently, [chromium/chromium/tags](https://github.com/chromium/chromium/tags)
> 
> as we linked an updatescript to the package, can r-ryantm handle updates this frequent?

We don't need to update the file constantly as it only gets updated about once a month in chromium anway https://github.com/chromium/chromium/commits/main/net/http/transport_security_state_static.json and as https://hstspreload.org/#opt-in and https://hstspreload.org/#removal clearly states that it can take some time, we do not create artificial stress here.
