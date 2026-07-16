From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datalab: add wayland support
Date: Thu, 16 Jul 2026 05:29:34 +0000
Message-ID: <542344.c4988530809@nixpkgs.nixlore.dev>
In-Reply-To: <542344@nixpkgs.nixlore.dev>
References: <542344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542344#issuecomment-4988530809
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 8 packages failed to build:

Apparently, this fails because of pyqt6 on darwin (see [comment](https://github.com/NixOS/nixpkgs/pull/542269#issuecomment-4982603234)).
