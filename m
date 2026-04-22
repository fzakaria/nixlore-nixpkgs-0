From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Check request] Add check verifying change log url.
Date: Wed, 22 Apr 2026 22:07:42 +0000
Message-ID: <512542.c4300262473@nixpkgs.nixlore.dev>
In-Reply-To: <512542@nixpkgs.nixlore.dev>
References: <512542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512542#issuecomment-4300262473
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to add it as a CI test or maybe in `nixpkgs-review` ?
(I'd be more in favor of CI test)

> I don’t know if other url fields such as ‘homepage’ verify the validity of the url

`changelog` and `downloadPage` from `meta` would be good to check too
From https://ryantm.github.io/nixpkgs/stdenv/meta/
