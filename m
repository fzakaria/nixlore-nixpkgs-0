From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-tmpfiles-clean.service always fails because filesystem is mounted with noatime
Date: Fri, 15 May 2026 15:11:04 +0000
Message-ID: <520485.c4460961289@nixpkgs.nixlore.dev>
In-Reply-To: <520485@nixpkgs.nixlore.dev>
References: <520485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520485#issuecomment-4460961289
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into the very same thing on my server (aarch64) and applied that patch, the patch does indeed seem to fix it
