From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libchamplain: remove libsoup 2.4 variant
Date: Sat, 30 May 2026 09:08:02 +0000
Message-ID: <525672.c4582358652@nixpkgs.nixlore.dev>
In-Reply-To: <525672@nixpkgs.nixlore.dev>
References: <525672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525672#issuecomment-4582358652
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, the soname and pkg-config name are the same between `libchamplain_libsoup3` and `libchamplain` so for external consumers, this might cause a break only apparent at runtime.

We might want to have a period of one NixOS release where libchamplain is replaced with `throw` to urge external dependents to migrate.

On the other hand, it has long been marked insecure so perhaps it does not warrant such caution. :woman_shrugging:
