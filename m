From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sat, 26 Jul 2025 14:26:50 +0000
Message-ID: <426401.c3121984726@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3121984726
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benaryorg Thanks for investigating! It really looks like the RTTI patch in `snappy` was accidentally removed; we should just add it back.

Do you want to add that to your PR #427905 (keeping `snappy` at version 1.2.2 but adding back the RTTI patch)?
