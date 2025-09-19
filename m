From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] gancio: 1.26.1 -> 1.28.0
Date: Fri, 19 Sep 2025 12:25:43 +0000
Message-ID: <444327.r3244631057@nixpkgs.nixlore.dev>
In-Reply-To: <444327@nixpkgs.nixlore.dev>
References: <444327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444327#pullrequestreview-3244631057
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Test ok. But beware of not using systemd-resolved 257.8 with `dnsovertls` enabled (https://github.com/NixOS/nixpkgs/issues/440073).

Reviewed-by: jbgi <jbgi@users.noreply.github.com>
