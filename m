From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 138.0.7204.100 -> 138.0.7204.157
Date: Wed, 23 Jul 2025 19:43:30 +0000
Message-ID: <427401.c3109912913@nixpkgs.nixlore.dev>
In-Reply-To: <427401@nixpkgs.nixlore.dev>
References: <427401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427401#issuecomment-3109912913
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but given the state of how google-chrome was before Jon and I got in

Can you elaborate on that?

Because I personally feel like `google-chrome` went downhill since it was split from `chromium` and is no longer being dragged along in `chromium` bumps.

There was only a single regression (#306010) in years before the split due to an upstream bug, which could not be patched against in the traditional sense, because this is a proprietary binary package, unlike `chromium`.
A regression that affected some Wayland users, in an update that contained 20+ security fixes, with multiple easy workarounds until upstream landed and released the proper fix.

Compare that to critical security updates that are skipped or weeks behind and fairly unhelpful commit messages.

Security-critical packages like browsers come with additional responsibilities, which, in my opinion, have not been met by you two since it this `google-chrome` was split.
