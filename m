From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: RFC 42 settings, deprecate old schema version
Date: Sun, 18 Oct 2026 15:52:48 +0000
Message-ID: <568438.c6251931843@nixpkgs.nixlore.dev>
In-Reply-To: <568438@nixpkgs.nixlore.dev>
References: <568438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568438#issuecomment-6251931843
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This deprecation is done poorly. It should use [`lib.mkRenamedOptionModule`](https://noogle.dev/f/lib/mkRenamedOptionModule/) instead of just changing it to `null` and silently breaking configurations.
