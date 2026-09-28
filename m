From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [26.05] matrix-continuwuity: mark as insecure, matrix-continuwuity_latest: init at 26.9.1
Date: Mon, 28 Sep 2026 12:30:35 +0000
Message-ID: <567772.c5869862076@nixpkgs.nixlore.dev>
In-Reply-To: <567772@nixpkgs.nixlore.dev>
References: <567772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567772#issuecomment-5869862076
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 At the time, we were against backporting this because of LDAP removal: https://github.com/NixOS/nixpkgs/pull/540449#issuecomment-4947712101

We (mostly @bartoostveen) have been doing an amazing job at backporting the security fixes, but this one sadly seems too complex to backport.

While I do agree things have changed due to the announced security vulnerabilities, I still feel like this should at least be an explicit upgrade.

We can revisit this for the next stable cycle, perhaps we will want to always backport regardless of (breaking) changes, given there are regular security fixes upstream and backporting is not always easy.
