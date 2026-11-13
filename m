From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.6.7 -> 1.6.9
Date: Fri, 13 Nov 2026 06:22:43 +0000
Message-ID: <586987.rc4560310783@nixpkgs.nixlore.dev>
In-Reply-To: <586987.patch.14e26fb426ae@nixpkgs.nixlore.dev>
References: <586987@nixpkgs.nixlore.dev> <586987.patch.14e26fb426ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586987#discussion_r4560310783
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix

if we add `--no-sign` i believe that should fix it; it might not be a bad idea to add that as a shared flag in the tauri builder so it doesn't have to keep getting duplicated by all the apps that use it
