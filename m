From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] waydroid-helper: various fixes
Date: Tue, 05 Aug 2025 00:04:21 +0000
Message-ID: <429140.c3152843055@nixpkgs.nixlore.dev>
In-Reply-To: <429140@nixpkgs.nixlore.dev>
References: <429140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429140#issuecomment-3152843055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A similar update with fixes was merged a few days ago already but I still have some questions to clarify:

- Where is the attr, libcap being used?
- gettext is a python builtin, you don't need to install the c binary.
