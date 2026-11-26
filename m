From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stable-diffusion-cpp: master-1104-5dcfa79 -> master-1133-52491bd
Date: Thu, 26 Nov 2026 20:17:07 +0000
Message-ID: <593711.c7202495221@nixpkgs.nixlore.dev>
In-Reply-To: <593711@nixpkgs.nixlore.dev>
References: <593711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593711#issuecomment-7202495221
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's your objection? This starts with a digit, the first component is a monotonically increasing number, and this is what upstream calls versions, released according to their CI criteria. This fulfills the version requirement on our side (monotonicity), and versions are easily comparable with upstream versions.

You could patch the updater to drop the hash part, and use just the number. Saying that upstream does not assign versions is outright false, so the number part should be kept. Suffixing a date afterwards would be against the latter of the policy, but harmless.

Dropping upstream counter is destroying information for aesthetical reasons, this is what is wrong with a large part of style guidelines we have, but going in that direction _beyond_ what badly written style guides ask for is just too much.
