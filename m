From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sommelier: add no-dmabuf-fixup patch to fix GPU support (and update 126.0 -> 138.0)
Date: Fri, 29 Aug 2025 09:44:47 +0000
Message-ID: <438115.c3236425288@nixpkgs.nixlore.dev>
In-Reply-To: <438115@nixpkgs.nixlore.dev>
References: <438115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438115#issuecomment-3236425288
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should wait a little to see if upstream responds?  Could also try sending them an `#ifdef DRM_IOCTL_VIRTGPU_RESOURCE_INFO_CROS` patch and see if Cunningham's law works!
