From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud{33,34,35}: use symlink to cacerts instead of vendored bundle
Date: Wed, 21 Oct 2026 06:49:33 +0000
Message-ID: <576600.c6309924104@nixpkgs.nixlore.dev>
In-Reply-To: <576600@nixpkgs.nixlore.dev>
References: <576600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576600#issuecomment-6309924104
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already do this in the module by setting `default_certificates_bundle_path` there. This has the benefit that we're also applying blacklisted things from the ca module, i.e. changes like the one that was done yesterday are already applied.
