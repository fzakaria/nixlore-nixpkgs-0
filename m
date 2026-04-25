From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yasr: fix build with gcc15
Date: Sat, 25 Apr 2026 03:11:55 +0000
Message-ID: <511186.c4317744244@nixpkgs.nixlore.dev>
In-Reply-To: <511186@nixpkgs.nixlore.dev>
References: <511186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511186#issuecomment-4317744244
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the best way to handle this is to provide a nixos/home manager module to help configure backends. And better diagnostic message if no backend is configured properly.
