From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nushell: 0.106.1 -> 0.107.0, nushellPlugins.*: update
Date: Sat, 06 Sep 2025 23:58:28 +0000
Message-ID: <439871.c3263293759@nixpkgs.nixlore.dev>
In-Reply-To: <439871@nixpkgs.nixlore.dev>
References: <439871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439871#issuecomment-3263293759
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timon-schelling You mean plugins that are present in nixpkgs too? Because for other plugins it makes little sense to delay the merge, or even prevent breakage as users may just opt to stick to an older nixpkgs-unstable commit if they need compat with _external_ tools. Also two weeks is basically half the development cycle of nushell.
