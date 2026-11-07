From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: XDG Base Directory Specification environment variables
Date: Sat, 07 Nov 2026 16:12:41 +0000
Message-ID: <432111.c6709621483@nixpkgs.nixlore.dev>
In-Reply-To: <432111@nixpkgs.nixlore.dev>
References: <432111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432111#issuecomment-6709621483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still consider this a breaking change and to late for 26.11.

Most programs handle XDG_* custom and some have broken behavior and I am sure we find a handful of programs which now think there state is somewhere else and all data is seemingly lost.
