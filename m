From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aube: 1.9.1 -> 1.26.0
Date: Sat, 11 Jul 2026 14:59:36 +0000
Message-ID: <539678.c4946966679@nixpkgs.nixlore.dev>
In-Reply-To: <539678@nixpkgs.nixlore.dev>
References: <539678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539678#issuecomment-4946966679
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

previously i tried upgrading aube to 1.26.0, and your pr succeed it. On the x86_64-linux (which is my platform), you can try disabling `max_per_host_evicts_oldest` and `invalidate_removes_all_for_host` in check.
