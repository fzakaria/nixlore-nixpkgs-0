From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vessel: migrate to by-name, use multilib, modernize
Date: Fri, 27 Mar 2026 05:18:03 +0000
Message-ID: <500560.r4018915172@nixpkgs.nixlore.dev>
In-Reply-To: <500560@nixpkgs.nixlore.dev>
References: <500560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500560#pullrequestreview-4018915172
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of using `pkgsi686Linux` everywhere, can we not instead set `meta.platforms = [ "i686-linux" ];`?
