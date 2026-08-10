From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rocmPackages.rocprofiler-sdk: fix build with fmt 12.2.0
Date: Mon, 10 Aug 2026 14:32:43 +0000
Message-ID: <551149.c5241696268@nixpkgs.nixlore.dev>
In-Reply-To: <551149@nixpkgs.nixlore.dev>
References: <551149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551149#issuecomment-5241696268
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔  I now glanced at the announcement.  Maybe it's easier and cleaner to just build with `-DFMT_DEPRECATED_HEAVY_CORE` for now?
