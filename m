From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: fix service not starting due to missing nameservers
Date: Fri, 23 Jan 2026 16:26:25 +0000
Message-ID: <477843.c3791088305@nixpkgs.nixlore.dev>
In-Reply-To: <477843@nixpkgs.nixlore.dev>
References: <477843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477843#issuecomment-3791088305
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not quite convinced that overwriting the DNS configuration is a sane default configuration.

I agree it's a bad default but this was done in order to avoid a breaking change: https://github.com/juanfont/headscale/pull/2640
