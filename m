From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_miniflux:_2.2.17_=E2=86=92_2.2.18?=
Date: Sun, 15 Mar 2026 22:37:13 +0000
Message-ID: <500034.c4064062555@nixpkgs.nixlore.dev>
In-Reply-To: <500034@nixpkgs.nixlore.dev>
References: <500034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500034#issuecomment-4064062555
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I lean towards backporting this to `release-25.11` despite the breaking changes. I'd be surprised if there is even a single user on `release-25.11` who relies on being able to fetch feeds from private networks.

I'd rather have this (and future version bumps) fixed on `release-25.11`.

Thoughts?
