From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.plugin-git: 0.3 -> 0.4
Date: Mon, 06 Apr 2026 11:02:31 +0000
Message-ID: <507092.c4191830330@nixpkgs.nixlore.dev>
In-Reply-To: <507092@nixpkgs.nixlore.dev>
References: <507092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507092#issuecomment-4191830330
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Seems to have failed because in 25.11 it's still using `rev = "refs/tags/v${version}";` instead of `tag = "v${version}";`. Done manually here: https://github.com/NixOS/nixpkgs/pull/507236
