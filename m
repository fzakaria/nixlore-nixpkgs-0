From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: update ecosystem to 0.11.0
Date: Mon, 04 May 2026 17:40:05 +0000
Message-ID: <492535.c4373144795@nixpkgs.nixlore.dev>
In-Reply-To: <492535@nixpkgs.nixlore.dev>
References: <492535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492535#issuecomment-4373144795
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated but I wonder how best to work with the propagated build inputs.
Would it make sense to propagate pretty much all build inputs from `wayfire`, so we can remove them from `wcm` / `wayfire-plugins-extra`?

The `meson.build` in the repositories are a bit inconsistent in what dependencies they explicitly require and which ones are assumed to be provided by wayfire.
