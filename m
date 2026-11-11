From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcat: migrate package variant to by-name
Date: Wed, 11 Nov 2026 04:12:11 +0000
Message-ID: <584528.c6786795170@nixpkgs.nixlore.dev>
In-Reply-To: <584528@nixpkgs.nixlore.dev>
References: <584528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584528#issuecomment-6786795170
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note: We would like to discourage usage of `overrideAttrs` in-tree due to its ad-hoc nature. When there is officially sanctioned attribute modification like this, it is best to use `lib.makeOverridable`. I know this is a long-standing package so it's been like this for a while.
