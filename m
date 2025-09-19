From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] curlMinimal: apply patches for CVE-2025-9086 and CVE-2025-10148
Date: Fri, 19 Sep 2025 06:17:27 +0000
Message-ID: <441889.c3310759979@nixpkgs.nixlore.dev>
In-Reply-To: <441889@nixpkgs.nixlore.dev>
References: <441889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441889#issuecomment-3310759979
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `curlFull` build:
https://hydra.nixos.org/build/307337093/nixlog/4/tail
/cc the staging-next-2505: https://github.com/NixOS/nixpkgs/pull/442130
