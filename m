From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Sun, 04 Oct 2026 20:01:10 +0000
Message-ID: <567960.c5983847647@nixpkgs.nixlore.dev>
In-Reply-To: <567960@nixpkgs.nixlore.dev>
References: <567960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567960#issuecomment-5983847647
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the Lix side, we plan to release 2.96 and [drop 2.94 as usual](https://github.com/NixOS/nixpkgs/pull/570260) to support only 2.95/2.96 in the 26.11 release cycle. 2.96 will introduce a couple of (almost invisible) breaking changes (integer corruptions, weird commands that builds instead of erroring, Flakes (slight) triviality changes).

We have other improvements for the Lix module and overlays planned which are not planned to be breaking.
