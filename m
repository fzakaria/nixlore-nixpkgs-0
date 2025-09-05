From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weasis: 4.6.2 -> 4.6.3; add support for aarch64-darwin and aarch64-linux
Date: Fri, 05 Sep 2025 18:03:52 +0000
Message-ID: <435242.c3259298872@nixpkgs.nixlore.dev>
In-Reply-To: <435242@nixpkgs.nixlore.dev>
References: <435242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435242#issuecomment-3259298872
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this out, @dwt, the issue seems to be related to sandbox builds. Haven't been able to find a way to make `/usr/bin/codesign` available in the build env or patch the absolute path in `MacAppImageBuilder`.
