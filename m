From: "majkrzak" <majkrzak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio: fails to validate SDK
Date: Tue, 01 Dec 2026 13:56:00 +0000
Message-ID: <558397.c7313421953@nixpkgs.nixlore.dev>
In-Reply-To: <558397@nixpkgs.nixlore.dev>
References: <558397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558397#issuecomment-7313421953
X-GitHub-Login: majkrzak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make it work with my [experiments](https://github.com/majkrzak/george/blob/master/flake/devshell.nix), i had to populate some files manually. In particular: `~/.config/Google/AndroidStudio.../options/android.sdk.path.xml` and `~/.config/Google/AndroidStudio.../options/jdk.table.xml`.
