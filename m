From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: Remove `default = "auto"` from `fsType`
Date: Sun, 21 Sep 2025 17:26:05 +0000
Message-ID: <444829.c3316137181@nixpkgs.nixlore.dev>
In-Reply-To: <444829@nixpkgs.nixlore.dev>
References: <444829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444829#issuecomment-3316137181
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I think it should instead say "should not be used because it can cause a failure to boot", just to make it more concerning.

@Frontear Well, it's no more true now than it was before. It will be the systemd-initrd-by-default PR that makes it more of an issue by resulting in ext not being included by default, so the release notes about that incompatibility will be made in that PR.
