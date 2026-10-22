From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: 0.54.0 -> 0.55.1
Date: Thu, 22 Oct 2026 06:13:24 +0000
Message-ID: <538692.c6334105140@nixpkgs.nixlore.dev>
In-Reply-To: <538692@nixpkgs.nixlore.dev>
References: <538692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538692#issuecomment-6334105140
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in https://github.com/NixOS/nixpkgs/pull/538692#pullrequestreview-4631528578, I previously suggested stopping backports because of breaking changes.

Now, I would like to proceed with this and the following backports to fix the security issue in https://github.com/NixOS/nixpkgs/issues/576544. It is already fixed on [master](https://github.com/NixOS/nixpkgs/commit/cc498311ac63859249ffef3979696a6384df8976).
`dprint` is basically a leaf package except for its plugins, and upstream has changed too much to update only `Cargo.*` safely.
