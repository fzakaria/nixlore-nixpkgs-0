From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-extensions: Fix tests on darwin
Date: Fri, 26 Sep 2025 12:38:33 +0000
Message-ID: <446293.c3338536786@nixpkgs.nixlore.dev>
In-Reply-To: <446293@nixpkgs.nixlore.dev>
References: <446293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446293#issuecomment-3338536786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per default it uses an in memory DB https://github.com/django-extensions/django-extensions/blob/2edf65b7eb5ed7ddc00f4834962d6225d3bf5911/tests/testapp/settings.py#L37
