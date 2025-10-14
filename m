From: "0xzer0x" <0xzer0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-pray: init at 0.1.13
Date: Tue, 14 Oct 2025 12:55:16 +0000
Message-ID: <451927.rc2429061215@nixpkgs.nixlore.dev>
In-Reply-To: <451927.rc2428914028@nixpkgs.nixlore.dev>
References: <451927@nixpkgs.nixlore.dev> <451927.rc2428914028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451927#discussion_r2429061215
X-GitHub-Login: 0xzer0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix

Build commit is not required but build time is required to have a value in order not to break `version` subcommand.
