From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] removeBinaryBlobsHook: init
Date: Wed, 02 Dec 2026 12:32:08 +0000
Message-ID: <596565.rc4769543980@nixpkgs.nixlore.dev>
In-Reply-To: <596565.rc4768969632@nixpkgs.nixlore.dev>
References: <596565@nixpkgs.nixlore.dev> <596565.rc4768969632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596565#discussion_r4769543980
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202123208.jVa_xjSohaO9URKPsbU8iH6hBHM8ECx0GlfBvIYB2fE@z>

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix

`{ null = <whatever>; }` gets ignored by nix. Creating attrsets is expensive, we do these conditional nulls to save on attrset creation as compared to `lib.optionalAttrs`.
