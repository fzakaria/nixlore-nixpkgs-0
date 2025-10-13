From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: add arrayOf type
Date: Mon, 13 Oct 2025 13:03:12 +0000
Message-ID: <451499.r3331554568@nixpkgs.nixlore.dev>
In-Reply-To: <451499@nixpkgs.nixlore.dev>
References: <451499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451499#pullrequestreview-3331554568
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea.

A few things still need to be done.
- See review comment about the `description`
- Please add tests in `lib/tests/modules.sh` (at least a success case and a test case to check the error message)
- Please add documentation in `nixos/doc/manual/development/option-types.section.md`
