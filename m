From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_wine-staging_10.5_=E2=86=92_10.18?=
Date: Sat, 15 Nov 2025 16:57:47 +0000
Message-ID: <460937.c3536672642@nixpkgs.nixlore.dev>
In-Reply-To: <460937@nixpkgs.nixlore.dev>
References: <460937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460937#issuecomment-3536672642
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it isn’t usually a problem for end users, wine-unstable occasionally has changes that break packages. I run into it with my out-of-tree FFXIV derivation, and it was a big problem with trying to get GPTK patches into nixpkgs. It was also a source of issues with yabridge.

Wine is not a package where it stops working if users aren’t on the latest version, so it doesn’t feel like an appropriate backport target. If users _really_ need the latest version, they can always get it from unstable.
