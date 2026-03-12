From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.protobuf4: Fix tests
Date: Thu, 12 Mar 2026 18:30:29 +0000
Message-ID: <461900.c4049063878@nixpkgs.nixlore.dev>
In-Reply-To: <461900@nixpkgs.nixlore.dev>
References: <461900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461900#issuecomment-4049063878
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I think the second one is fixed by https://github.com/protocolbuffers/protobuf/pull/22172; however, there hasn’t been a new release, so the best we can do is pull the patch from that PR instead of having our own. The first one does not seem to be fixed yet, I guess we could shoot it upstream, yeah.
