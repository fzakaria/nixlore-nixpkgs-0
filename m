From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] various: refactor and move to pkgs/by-name
Date: Tue, 10 Feb 2026 20:26:50 +0000
Message-ID: <486114.rc2790118741@nixpkgs.nixlore.dev>
In-Reply-To: <486114.rc2789337785@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev> <486114.rc2789337785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114#discussion_r2790118741
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shishi/package.nix b/pkgs/by-name/sh/shishi/package.nix

Yeah this is about the rebuild count.
I don't plan to make a follow-up pr specifically for this, but refactoring usages of null packages is a thing i might do in the future.
