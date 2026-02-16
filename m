From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libation: fix darwin build
Date: Mon, 16 Feb 2026 15:39:27 +0000
Message-ID: <491046.c3909144269@nixpkgs.nixlore.dev>
In-Reply-To: <491046@nixpkgs.nixlore.dev>
References: <491046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491046#issuecomment-3909144269
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't the only package affected.  See #491047.  I expect anything using avalonia would have the same problem.

I can probably come up with a way to do this automatically in the nuget package overrides, but for now I'm just fixing the individual packages.
