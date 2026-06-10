From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nut: fix systemd units to more closely match upstream units
Date: Wed, 10 Jun 2026 04:31:14 +0000
Message-ID: <530197.rc3385509007@nixpkgs.nixlore.dev>
In-Reply-To: <530197@nixpkgs.nixlore.dev>
References: <530197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530197#discussion_r3385509007
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nut/hardcode-systemd-analyze.patch b/pkgs/by-name/nu/nut/hardcode-systemd-analyze.patch

I can confirm that this patch is required (passing `systemd` to the native build inputs doesn't fix the issue).
