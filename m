From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: 12.0 -> 12.0.2
Date: Sat, 14 Feb 2026 20:44:33 +0000
Message-ID: <480772.c3902491315@nixpkgs.nixlore.dev>
In-Reply-To: <480772@nixpkgs.nixlore.dev>
References: <480772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480772#issuecomment-3902491315
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a very minor API change in scripting (that I doubt anyone uses). Changelog specifies that:

> Ghidra 12.0 is fully backward compatible with project data from previous releases. However, programs and data type archives which are created or modified in 12.0 will not be usable by an earlier Ghidra version.

and ghidra 12 has many new features such as pyghidra that we're actively trying to get working/merged into nixpkgs in other PRs.
