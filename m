From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc-gateway: 2.29.0 -> 2.30.0
Date: Fri, 21 Aug 2026 17:34:28 +0000
Message-ID: <549421.rc3832351614@nixpkgs.nixlore.dev>
In-Reply-To: <549421.patch.cb1f9a57ac7c@nixpkgs.nixlore.dev>
References: <549421@nixpkgs.nixlore.dev> <549421.patch.cb1f9a57ac7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549421#discussion_r3832351614
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grpc-gateway/package.nix b/pkgs/by-name/gr/grpc-gateway/package.nix

`protoc-gen-openapiv3` was added in 2.30.0, so we may want to add a test here once they add a `--version` flag (I don't think it's implemented yet).
