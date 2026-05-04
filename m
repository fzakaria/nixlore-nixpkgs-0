From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: update ecosystem to 0.11.0
Date: Mon, 04 May 2026 20:27:59 +0000
Message-ID: <492535.c4374245487@nixpkgs.nixlore.dev>
In-Reply-To: <492535@nixpkgs.nixlore.dev>
References: <492535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492535#issuecomment-4374245487
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unrelated but I wonder how best to work with the propagated build inputs. Would it make sense to propagate pretty much all build inputs from `wayfire`, so we can remove them from `wcm` / `wayfire-plugins-extra`?
> 
> The `meson.build` in the repositories are a bit inconsistent in what dependencies they explicitly require and which ones are assumed to be provided by wayfire.

yea sure we could try that but i doubt we can gain much from it
