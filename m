From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Tue, 21 Apr 2026 19:03:41 +0000
Message-ID: <512100.rc3119736286@nixpkgs.nixlore.dev>
In-Reply-To: <512100.patch.86cc007b3c38@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.patch.86cc007b3c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r3119736286
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/fetch-ios-sdk.nix b/pkgs/by-name/ap/apple-sdk/common/fetch-ios-sdk.nix

While not enforced currently for the Darwin hierarchy, `by-name` is not supposed to reference files from outside the package. Can this just be `buildPlatform.darwin.xcode`?
