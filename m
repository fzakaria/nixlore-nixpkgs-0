From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use toLower on CPE product field
Date: Tue, 06 Oct 2026 07:18:12 +0000
Message-ID: <567232.rc4192566716@nixpkgs.nixlore.dev>
In-Reply-To: <567232.patch.033b03871d23@nixpkgs.nixlore.dev>
References: <567232@nixpkgs.nixlore.dev> <567232.patch.033b03871d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567232#discussion_r4192566716
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix

You can add `toLower` here and use it without `lib.` to avoid paying for attribute lookup on each evaluation.
