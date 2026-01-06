From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildPython*`: Document arguments unable to reference directly from `finalAttrs`
Date: Tue, 06 Jan 2026 17:37:13 +0000
Message-ID: <477007.c3715647060@nixpkgs.nixlore.dev>
In-Reply-To: <477007@nixpkgs.nixlore.dev>
References: <477007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477007#issuecomment-3715647060
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that Ididn't pass `format` to `stdenv.mkDerivation` at all as `format` is deprecated. See #253154
