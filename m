From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.installed-tests.gjs: fix build
Date: Sat, 29 Aug 2026 09:43:00 +0000
Message-ID: <557190.r5057542379@nixpkgs.nixlore.dev>
In-Reply-To: <557190@nixpkgs.nixlore.dev>
References: <557190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557190#pullrequestreview-5057542379
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, test passes.

I asked around in the GNOME matrix channel, what the current state of the installed-tests is, and apparently they pre-date the CI/CD setup the GNOME repos have now and are hard to maintain and often get out of date. So I wouldn't be surprised this is why the test still depends on GTK 3.
Other distros also seem to use the tests, but nowadays at least some of them aren't really all that maintained anymore

reference: https://matrix.to/#/!wFniwrJWXrhfDnJOhm:gnome.org/$K6LhGFAN_rt-w9pZh9GqZtMbCe6mcBVkvFJsFjvugxo?via=gnome.org&via=matrix.org&via=node.marinchik.ink

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
