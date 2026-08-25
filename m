From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bun: 1.3.13 -> 1.4.2 with resolution of downstream package failures
Date: Tue, 25 Aug 2026 23:12:17 +0000
Message-ID: <556047.c5418176812@nixpkgs.nixlore.dev>
In-Reply-To: <556047@nixpkgs.nixlore.dev>
References: <556047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556047#issuecomment-5418176812
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about using #555390 for the build method?

Compiling from source is unnecessary. Both methods finally lead to the same downstream failures if we don't resolve them. And that method alone introduced thousands of lines of complex Python script, JSON dependency locking, and ugly source patching that can break anytime.
