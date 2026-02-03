From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate: 1.2.0 -> 1.4.2
Date: Tue, 03 Feb 2026 21:12:57 +0000
Message-ID: <477365.r3747624456@nixpkgs.nixlore.dev>
In-Reply-To: <477365@nixpkgs.nixlore.dev>
References: <477365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477365#pullrequestreview-3747624456
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

OK. I've ran the nixos tests, tested the curl-impersonate binaries manually, and did some basic tests on some of the other "dependencies" too. I think some of the dependencies may accidentally be depending on curl-impersonate and don't actually use or need any of the impersonate fork features, but rather just want libcurl and are using the unassuming curl cffi library (which is, in fact, bindings for curl-impersonate...) I kind of want to go knocking on some of the upstreams to make sure this is really what they intended, but it's not really a huge deal. curl-impersonate itself seems to still work, which I've validated by testing to make sure the ja3 hashes are as expected. The `--impersonate` flag on yt-dlp is still working. I can't think of anything else to test. LGTM!

Reviewed-by: jchv <jchv@users.noreply.github.com>
