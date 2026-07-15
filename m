From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flannel: 0.28.6 -> 0.28.7
Date: Wed, 15 Jul 2026 14:44:11 +0000
Message-ID: <542138.c4981893326@nixpkgs.nixlore.dev>
In-Reply-To: <542138@nixpkgs.nixlore.dev>
References: <542138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542138#issuecomment-4981893326
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. This appears to have been a release race: the nixpkgs update commit predates upstream's final v0.28.6 release commit. I don't expect it to recur, so I've kept the existing `v${version}` pattern.
