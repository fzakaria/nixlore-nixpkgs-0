From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxManualConfig: reinstate Rust
Date: Sat, 23 Aug 2025 17:58:41 +0000
Message-ID: <436245.c3217226867@nixpkgs.nixlore.dev>
In-Reply-To: <436245@nixpkgs.nixlore.dev>
References: <436245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436245#issuecomment-3217226867
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do, but stuff outside `env` isn’t exported.

I wrote the `__structuredAttrs` change that broke this and am quite familiar with what it changes; I just missed this. So at least in this case a guide would not have avoided the problem.
