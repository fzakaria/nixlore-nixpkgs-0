From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RAUC: Improper Signing of Plain Bundles Exceeding 2 GiB
Date: Wed, 01 Apr 2026 07:21:13 +0000
Message-ID: <505606.c4168073055@nixpkgs.nixlore.dev>
In-Reply-To: <505606@nixpkgs.nixlore.dev>
References: <505606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505606#issuecomment-4168073055
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed due to removal of `rec` and usage of `finalAttrs`, manual backport for 25.11 is https://github.com/NixOS/nixpkgs/pull/505629.
