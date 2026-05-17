From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: skip flaky syncreplication tests
Date: Sun, 17 May 2026 00:59:41 +0000
Message-ID: <515956.c4468703708@nixpkgs.nixlore.dev>
In-Reply-To: <515956@nixpkgs.nixlore.dev>
References: <515956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515956#issuecomment-4468703708
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c @SuperSandro2000 Do you have input on making backport(s) for this? (Since the easiest / main way of creating a backport is for a maintainer to add a label, I figure I should ask directly, rather than trying to make my own PR for it.) From what I can tell, this should be backported to at least **staging-26.05**, but maybe it would also be good to add this change to staging-25.11 as well? I *think* the current cached build for 25.11 is fine, but if there's an update that ends up backported to 25.11 in the last few months of support, then this update might still be necessary.

EDIT: Just to clarify, a backport to 26.05 ***wouldn't*** have been necessary if the original timeline was kept. This was merged on the 8th, and the last staging-next cycle to reach 26.05 was supposed to start on the 11th. However, according to #503391, a staging-next cycle was skipped, and the current staging, which includes this change, won't make it to the release.
