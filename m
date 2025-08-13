From: "bdim404" <bdim404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Wed, 13 Aug 2025 06:48:58 +0000
Message-ID: <432872.c3182398209@nixpkgs.nixlore.dev>
In-Reply-To: <432872@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#issuecomment-3182398209
X-GitHub-Login: bdim404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bdim404 I tried to cleanup a bit the pr for you. Unfortunately, pymp4 tests are still failing. After some investigation, this is caused by construct dependency, being not compatible with the one expected. There is https://github.com/beardypig/pymp4/pull/24, but it seems that more work it needed to make it work with python 3.13

@Stzx  @yzhou216 You can find here.

and 

> a patch that makes pymp4 works properly with the latest version of constructs would be great
