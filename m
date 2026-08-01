From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Sat, 01 Aug 2026 02:11:51 +0000
Message-ID: <442017.rc3694346014@nixpkgs.nixlore.dev>
In-Reply-To: <442017.rc3693173439@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev> <442017.rc3693173439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#discussion_r3694346014
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md

For CMake variables, another issue is that a Nix attribute value and a CMake variable value don't have a 1:1 relationship. Both `true` and `"ON"` maps to `ON`.

(Of course we could address the conversion manually should mutating the JSON file becomes a common practice.)
