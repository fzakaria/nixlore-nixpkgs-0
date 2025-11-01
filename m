From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt6801: kernel build errors in 6.17.5
Date: Sat, 01 Nov 2025 13:08:00 +0000
Message-ID: <457272.c3476362529@nixpkgs.nixlore.dev>
In-Reply-To: <457272@nixpkgs.nixlore.dev>
References: <457272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457272#issuecomment-3476362529
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least based a quick look at the error messages, this seems like the patches for the driver might not have been properly applied? The patches for 6.16 and 6.15, in `pkgs/os-specific/linux/yt6801/`, should be relevant here as they explicitly fix at least some of the errors from the build log above.
