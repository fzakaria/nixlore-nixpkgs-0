From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inetutils: fix darwin builds not working due to warning
Date: Mon, 16 Feb 2026 16:50:21 +0000
Message-ID: <489909.rc2813312629@nixpkgs.nixlore.dev>
In-Reply-To: <489909.patch.7940c44603fd@nixpkgs.nixlore.dev>
References: <489909@nixpkgs.nixlore.dev> <489909.patch.7940c44603fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489909#discussion_r2813312629
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inetutils/tests-libls.sh.patch b/pkgs/by-name/in/inetutils/tests-libls.sh.patch

I presume the contextless nature of this patch was intentional in order to give it more longevity, and you should probably preserve it (by regenerating with `-U0`, presumably).
