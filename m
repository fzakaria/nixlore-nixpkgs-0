From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prefetch-npm-deps: fails with `file:` dependencies
Date: Tue, 27 Jan 2026 16:17:35 +0000
Message-ID: <484067.c3806121809@nixpkgs.nixlore.dev>
In-Reply-To: <484067@nixpkgs.nixlore.dev>
References: <484067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484067#issuecomment-3806121809
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sorta managed to fix this in my dotfiles: https://github.com/diogotcorreia/dotfiles/commit/9c993eafe11cbe359b5381fb7fa2635aa8f8aac7

I've opened a PR (https://github.com/NixOS/nixpkgs/pull/484423), with the caveat that `makeCacheWritable` needs to be enabled for `file:` dependencies to work.
