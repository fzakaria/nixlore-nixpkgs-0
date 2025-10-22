From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wheelwizard: init at 2.3.3
Date: Wed, 22 Oct 2025 12:15:55 +0000
Message-ID: <451649.c3432073281@nixpkgs.nixlore.dev>
In-Reply-To: <451649@nixpkgs.nixlore.dev>
References: <451649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451649#issuecomment-3432073281
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DerHalbGrieche it's also good practice to just squash code and do a force push when you've done multiple. It keeps the repo clean in the long run.

You can do `git reset --soft ${commit from before you started}` and then just do 1 big commit.

The maintainer commit should be separate, then you can init the package with you already in the maintainer list.
