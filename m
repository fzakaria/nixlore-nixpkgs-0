From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_7/10.aotriton: add filtered log build log output
Date: Wed, 09 Dec 2026 07:41:04 +0000
Message-ID: <598716.c7544033360@nixpkgs.nixlore.dev>
In-Reply-To: <598716@nixpkgs.nixlore.dev>
References: <598716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598716#issuecomment-7544033360
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discussed this with K900; he thinks the awk workaround is hacky and does not want to merge it as is. 
I left an aotriton rebuild running overnight, and without the custom `installPhase` the log is about 35 MiB, which is within limit. If we ever cross 64 MiB, it is better to first ask the infra team on matrix whether limit can be increased, and if not, we can come up with hacky workarounds.

Logs just in case: [aotriton-0.13b.drv.log.gz](https://github.com/user-attachments/files/36082890/aotriton-0.13b.drv.log.gz)
