From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Thu, 14 Aug 2025 12:10:41 +0000
Message-ID: <431307.c3188230767@nixpkgs.nixlore.dev>
In-Reply-To: <431307@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#issuecomment-3188230767
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird I wasn't able to replicate your issues on X11 (at least, not on i3wm), whether via executing the binary or passing the PR package to the Home-manager module. However, that was prior to reverting some changes which I pushed just earlier, particularly regarding Qt wrapping. That resolved the issue with invisible icons on Darwin, I wonder if it also addresses your case.
