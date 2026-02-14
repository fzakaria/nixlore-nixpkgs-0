From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: fix darwin build
Date: Sat, 14 Feb 2026 09:10:51 +0000
Message-ID: <489725.rc2807266115@nixpkgs.nixlore.dev>
In-Reply-To: <489725.rc2805528689@nixpkgs.nixlore.dev>
References: <489725@nixpkgs.nixlore.dev> <489725.rc2805528689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489725#discussion_r2807266115
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix

Well I would agree if this was a nit. If you check the [docs of Electron Builder regarding code signing](https://github.com/electron-userland/electron-builder/blob/master/pages/code-signing-mac.md#how-to-disable-code-signing-during-the-build-process-on-macos), they list two ways of disabling it: the env var above and the parameter added in this PR.

As the env var seems to be ineffective now we should *replace* it with the paramater from this PR.
