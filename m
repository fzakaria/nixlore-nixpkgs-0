From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Tue, 13 Oct 2026 19:10:35 +0000
Message-ID: <567960.c6153143402@nixpkgs.nixlore.dev>
In-Reply-To: <567960@nixpkgs.nixlore.dev>
References: <567960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567960#issuecomment-6153143402
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the Lix side: https://github.com/NixOS/nixpkgs/pull/573707 is now ready.
We have published with CppNix our security coordination (every release, the same running gag): https://discourse.nixos.org/t/security-advisory-for-nix-and-lix-october-2026/80547?u=raitobezarius.
Backported to 26.05 for the maintained releases.

Our next steps involve some changes around the NixOS module for Lix which should be our last "breaking changes" (in the sense module options shuffling around).
