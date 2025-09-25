From: "danielgafni" <danielgafni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slack: broken DPI scaling on wayland
Date: Thu, 25 Sep 2025 12:02:13 +0000
Message-ID: <445220.c3333614397@nixpkgs.nixlore.dev>
In-Reply-To: <445220@nixpkgs.nixlore.dev>
References: <445220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445220#issuecomment-3333614397
X-GitHub-Login: danielgafni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it stopped respecting the environment variables since like @dingiso noted `slack --ozone-platform=wayland` indeed does launch it in native wayland mode (no scaling issues)
