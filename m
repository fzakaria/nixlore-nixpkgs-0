From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: add option to use hyperscan or vectorscan
Date: Mon, 22 Sep 2025 16:11:14 +0000
Message-ID: <443372.c3319959232@nixpkgs.nixlore.dev>
In-Reply-To: <443372@nixpkgs.nixlore.dev>
References: <443372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443372#issuecomment-3319959232
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been running into this issue, so thanks for the option. I mentioned this issue here in the past: https://github.com/NixOS/nixpkgs/pull/370169#issuecomment-2837675219 and a potential fix mentioned by @FliegendeWurst was to build vectorscan with the SIMDe backend. This would require last vectorscan release only available on nixos-unstable though.

(ps: also renting the exact same old server, at OVH)
