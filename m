From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: 0-unstable-2025-11-24 -> 0-unstable-2026-02-13
Date: Sun, 28 Dec 2025 14:08:22 +0000
Message-ID: <467601.c3694774165@nixpkgs.nixlore.dev>
In-Reply-To: <467601@nixpkgs.nixlore.dev>
References: <467601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467601#issuecomment-3694774165
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a breaking change to the vhost-user protocol, so I'll need to update my tests, but doesn't seem like a breakage in crosvm.  Won't merge this myself until I can confirm it's working with my (fixed) tests, but no reason to stop somebody else merging in the meantime if they want to.
