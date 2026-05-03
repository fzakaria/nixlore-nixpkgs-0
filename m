From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/coredump: migrate to RFC 42-style settings
Date: Sun, 03 May 2026 20:58:39 +0000
Message-ID: <497098.r4216831478@nixpkgs.nixlore.dev>
In-Reply-To: <497098@nixpkgs.nixlore.dev>
References: <497098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497098#pullrequestreview-4216831478
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is generally a good idea.

Please separate the removal of `with lib;` into a separate commit.

Is there a test to execise this? If not, could you add one?
