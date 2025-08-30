From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: fix build
Date: Sat, 30 Aug 2025 14:49:28 +0000
Message-ID: <437042.c3239315809@nixpkgs.nixlore.dev>
In-Reply-To: <437042@nixpkgs.nixlore.dev>
References: <437042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437042#issuecomment-3239315809
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arut-plus Upstream here means https://github.com/xrelkd/clipcat.

@khaneliman `clipcat` is designed to be used on X or Wayland, so I think it's normal for it to fail to compile on Darwin. Maybe I can open another PR to restrict its build to linux.
