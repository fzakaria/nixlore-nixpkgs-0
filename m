From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: migrate applications/audio to by-name/ part 2
Date: Tue, 21 Oct 2025 13:15:35 +0000
Message-ID: <454032.rc2448224212@nixpkgs.nixlore.dev>
In-Reply-To: <454032.patch.89d1c448c152@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev> <454032.patch.89d1c448c152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032#discussion_r2448224212
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mb/mbrola-voices/package.nix b/pkgs/by-name/mb/mbrola-voices/package.nix

The commit message in `mbrola(-voices): move to by-name/ ` is wrong - you need to use `{}` instead of `()` for the right expansion syntax, so that ofborg can pick this up correctly.

(have not checked the other commit messages)
