From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: don't include `builtinDeps` as a bash variable
Date: Thu, 19 Mar 2026 14:17:10 +0000
Message-ID: <501131.c4090470946@nixpkgs.nixlore.dev>
In-Reply-To: <501131@nixpkgs.nixlore.dev>
References: <501131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501131#issuecomment-4090470946
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This (as in this PR) benefits users by reducing the build closure (I guess also half relevant since the users usually substitute the entire lix store path). While overriding builtinDeps is more niche and affects less users.
