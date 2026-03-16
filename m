From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: cleanup, fetch upstream certificates patch
Date: Mon, 16 Mar 2026 22:56:20 +0000
Message-ID: <500513.r3957027469@nixpkgs.nixlore.dev>
In-Reply-To: <500513@nixpkgs.nixlore.dev>
References: <500513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500513#pullrequestreview-3957027469
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The proper solution to this is probably just disabling the tests that depend on these certs - as even if the patch proposed here fixed the tests (see below, it doesn't), this would re-occur next year as the certs are only valid for that time

In the future, I would also try to limit the number of "cleanups" for build failure fixes like this. Cleanups tend to be *very* subjective, which can lead to unrelated conversations blocking said fix
