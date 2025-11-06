From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: needs to be build locally when config.rocmSupport is enabled
Date: Thu, 06 Nov 2025 14:46:55 +0000
Message-ID: <459100.c3497601561@nixpkgs.nixlore.dev>
In-Reply-To: <459100@nixpkgs.nixlore.dev>
References: <459100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459100#issuecomment-3497601561
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we might just need to update release-attrPaths.json. Looking.

Yes, it seems `onnxruntime` is missing from `release-attrPaths.json`, probably because support for ROCm was added later after #446976.
