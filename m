From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Tue, 15 Sep 2026 08:22:27 +0000
Message-ID: <442017.rc4013528922@nixpkgs.nixlore.dev>
In-Reply-To: <442017.rc3693173439@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev> <442017.rc3693173439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#discussion_r4013528922
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md

Oh wait, I have an idea.

We could add several helpers (including setters and getters) using the CMake's built-in JSON processing capability.
This way, we can make this PR a testbed of your idea.
