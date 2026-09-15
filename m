From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutechess: 1.4.0 -> 1.5.1
Date: Tue, 15 Sep 2026 20:29:17 +0000
Message-ID: <563462.r5215411207@nixpkgs.nixlore.dev>
In-Reply-To: <563462@nixpkgs.nixlore.dev>
References: <563462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563462#pullrequestreview-5215411207
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This update drops the libcutechess.a static library from $out/lib. Since it's strictly an internal dependency for Cute Chess that is handled differently now and upstream doesn't intend for it to be used externally, there's no reason to keep distributing it. LGTM! Builds and runs as expected.

Reviewed-by: iedame <iedame@users.noreply.github.com>
