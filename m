From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: do not parse the path part from Flake as a Path
Date: Mon, 22 Sep 2025 10:39:48 +0000
Message-ID: <445188.r3251821124@nixpkgs.nixlore.dev>
In-Reply-To: <445188@nixpkgs.nixlore.dev>
References: <445188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445188#pullrequestreview-3251821124
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've tested this and I can confirm that my use case which was broken by af8973050a97b09344bfdff27bfa1e91882b89be (`--flake foo#host` where `foo` is in my registry) now works :+1: 

Thank you very much :)

Reviewed-by: aciceri <aciceri@users.noreply.github.com>
