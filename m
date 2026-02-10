From: "L-Trump" <L-Trump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SiYuan has Arbitrary File Write via /api/file/copyFile leading to RCE
Date: Tue, 10 Feb 2026 09:02:50 +0000
Message-ID: <487280.c3876287724@nixpkgs.nixlore.dev>
In-Reply-To: <487280@nixpkgs.nixlore.dev>
References: <487280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487280#issuecomment-3876287724
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we're impacted by these recent siyuan CVEs very much: nixpkgs only packages the standalone siyuan desktop app, that's used locally only. Nixpkgs/NixOS doesn't provide an easy way to set up a server IIRC.

I agree. The upstream only presets users to provide SiYuan web services through Docker. Therefore, for users who need to use SiYuan to provide web services securely, using a restricted Docker environment or a hardened systemd service is a more reasonable choice. As for SiYuan running locally with GUI, it is reasonable to have arbitrary file access. Therefore, I believe that regarding the recent CVE issues related to SiYuan, we can wait for the upstream to fix them and release a stable version.
