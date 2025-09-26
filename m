From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.15.1 -> 10.17.0
Date: Fri, 26 Sep 2025 08:28:23 +0000
Message-ID: <442505.c3337353252@nixpkgs.nixlore.dev>
In-Reply-To: <442505@nixpkgs.nixlore.dev>
References: <442505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442505#issuecomment-3337353252
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested all the packages where I added `CI=true`, only `vue-language-server` is broken at first sight. Other packages behave like they previously did (either work by opening a GUI or a web server, language servers ask for extra arguments or programs requiring a config file, but nothing else is giving MODULE_NOT_FOUND errors).
Since 25.11 is not far away, I'm not too attached to backport this with a fix for vue-language-server, but there shouldn't be other breakages.
