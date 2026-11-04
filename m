From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Wed, 04 Nov 2026 00:46:51 +0000
Message-ID: <442017.rc4462252974@nixpkgs.nixlore.dev>
In-Reply-To: <442017.rc3693173439@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev> <442017.rc3693173439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#discussion_r4462252974
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md

I updated the CMake scripts to make them more general (less specific to `cmakeEntries` and `cmakeFlags`).

I also updated the test cases in PR #512469 to ensure the shell-variable-based path and the JSON-based path yields equivalent results, and fixed the implementation of this PR accordingly.
