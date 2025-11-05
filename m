From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: add module option `extraFsOptions` to `.amazonImage` for use with `make-disk-image`
Date: Wed, 05 Nov 2025 17:58:09 +0000
Message-ID: <458868.c3492610558@nixpkgs.nixlore.dev>
In-Reply-To: <458868@nixpkgs.nixlore.dev>
References: <458868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458868#issuecomment-3492610558
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little bit hesitant adding more options to this interface as I'm planning to deprecate/remove the image builder in favor of the repart-based one as that is also what AWS uses themselves for nixos images.
