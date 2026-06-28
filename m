From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs_24: fd tracking warnings ("opened in unmanaged mode twice") on aarch64-darwin due to libcxx 21 change
Date: Sun, 28 Jun 2026 15:28:00 +0000
Message-ID: <536039.c4826550747@nixpkgs.nixlore.dev>
In-Reply-To: <536039@nixpkgs.nixlore.dev>
References: <536039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536039#issuecomment-4826550747
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Limiting the change is a good idea indeed, doing that in https://github.com/NixOS/nixpkgs/pull/536336.

> Question about OfBorg logs:

I don't know much about OfBorg, but I'm pretty sure it doesn't do any cross-compilation. If a darwin-specific patch has no effect on Linux, it makes sense to apply it so if an update makes it outdated, it can be detected quicker (I haven't checked whether that was the case here)
