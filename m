From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Tue, 16 Jun 2026 05:24:21 +0000
Message-ID: <515614.c4715263491@nixpkgs.nixlore.dev>
In-Reply-To: <515614@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#issuecomment-4715263491
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder, does this need some kind of 26.05 backport?  For example, `appstream` still fails after `staging*26.05`: https://hydra.nixos.org/job/nixpkgs/staging-next-26.05/appstream.aarch64-darwin (and `zathura` depends on that, too)
