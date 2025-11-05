From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: add module option `extraFsOptions` to `.amazonImage` for use with `make-disk-image`
Date: Wed, 05 Nov 2025 21:59:18 +0000
Message-ID: <458868.c3493696328@nixpkgs.nixlore.dev>
In-Reply-To: <458868@nixpkgs.nixlore.dev>
References: <458868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458868#issuecomment-3493696328
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a little bit hesitant adding more options to this interface as I'm planning to deprecate/remove the image builder in favor of the repart-based one as that is also what AWS uses themselves for nixos images.

Fair enough. Is that builder already ready and supports configuration for things like bytes-to-inode ratio? If so, then I can close. If not, then I don't see a reason to give folks some more configuration options, even if they're likely to be rarely used and subject to imminent deprecation.
