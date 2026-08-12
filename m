From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: enable structuredAttrs
Date: Wed, 12 Aug 2026 10:45:12 +0000
Message-ID: <551632.c5265662630@nixpkgs.nixlore.dev>
In-Reply-To: <551632@nixpkgs.nixlore.dev>
References: <551632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551632#issuecomment-5265662630
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tentatively approving. I could not build it given the huge rebuilds involved, but as long as stdenv supports __strcturedAttrs (it does, right ?) there should be no problem with this one.

Yeah, `stdenv` definitely supports it - and it has been tested quite extensively as part of https://github.com/NixOS/nixpkgs/pull/551108 .
