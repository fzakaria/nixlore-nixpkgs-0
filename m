From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] weblate: 2026.6.1 -> 2026.9
Date: Thu, 17 Sep 2026 15:16:13 +0000
Message-ID: <540351.c5716781085@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351#issuecomment-5716781085
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I got refused by your review, I now removed `finalPackage` altogether and override `cfg.package` in the `packageOverrides`, is that in the spirit of what you wanted?
