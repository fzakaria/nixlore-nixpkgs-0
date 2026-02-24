From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Tue, 24 Feb 2026 10:02:31 +0000
Message-ID: <488508.rc2845775494@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2837917283@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2837917283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2845775494
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0001-Start-device-units-for-uninitialised-encrypted-devic.patch b/pkgs/os-specific/linux/systemd/0001-Start-device-units-for-uninitialised-encrypted-devic.patch

Do you have an issue somewhere? There is no indication this has never worked. `nixosTests.swap-random-encryption` passes on master and with this change as well.
