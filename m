From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add transitive dependencies to check environment
Date: Sun, 26 Jul 2026 17:14:58 +0000
Message-ID: <545516.c5084544898@nixpkgs.nixlore.dev>
In-Reply-To: <545516@nixpkgs.nixlore.dev>
References: <545516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545516#issuecomment-5084544898
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is a cool feature thanks for looking into it. Right now I think it ignores pure lua dependencies (like penlight).
What might be the easiest path is to use `neovimUtils.makeVimPackageInfo (dependencies ++ checkInputs)` to get the full view of dependencies ( runtimeDeps, luaDependencies, userPluginConfigs and so on).
