From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stable-diffusion-cpp: master-1104-5dcfa79 -> master-1133-52491bd
Date: Thu, 26 Nov 2026 20:23:34 +0000
Message-ID: <593711.c7202622147@nixpkgs.nixlore.dev>
In-Reply-To: <593711@nixpkgs.nixlore.dev>
References: <593711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593711#issuecomment-7202622147
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's your objection? This starts with a digit

It starts with `m`.

> the first component is a monotonically increasing number

The first component is `master`.

> You could patch the updater to drop the hash part, and use just the number. Saying that upstream does not assign versions is outright false, so the number part should be kept.

I'd still think that upstream's approach is questionable (might as well just leave the "release" artifacts as CI artifacts, if you consider every commit that builds on CI a "release"), but *sure*, that'd be fine ig (assuming `master-` also gets dropped).
