From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.1.0-unstable-2026-09-16
Date: Fri, 23 Oct 2026 15:35:11 +0000
Message-ID: <506626.c6368591040@nixpkgs.nixlore.dev>
In-Reply-To: <506626@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626#issuecomment-6368591040
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also on licensing, upstream uses a mix of `GPL-2.0` (https://github.com/intel/intel-lpmd/blob/main/src/include/thermal.h) and `GPL-2.0-or-later` (most other files). I changed to `gpl2Plus`, matching Arch Linux's packaging.
