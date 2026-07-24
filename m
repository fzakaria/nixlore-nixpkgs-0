From: "leonbohn" <leonbohn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paho-mqtt: backport fix for flaky tests
Date: Fri, 24 Jul 2026 20:45:46 +0000
Message-ID: <545193.c5074231812@nixpkgs.nixlore.dev>
In-Reply-To: <545193@nixpkgs.nixlore.dev>
References: <545193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545193#issuecomment-5074231812
X-GitHub-Login: leonbohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, @JamieMagee has fixed this issue upstream https://github.com/eclipse-paho/paho.mqtt.python/pull/934.
This PR now simply backports this fix. I hope that force pushing was the right call.

Unfortunately, I had to manually create a patch file since the changes do not cleanly apply after applying the other patch related to ssl certificates.
