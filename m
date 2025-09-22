From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-cors-headers: 4.7.0 -> 4.9.0
Date: Mon, 22 Sep 2025 01:42:28 +0000
Message-ID: <443960.c3316482576@nixpkgs.nixlore.dev>
In-Reply-To: <443960@nixpkgs.nixlore.dev>
References: <443960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443960#issuecomment-3316482576
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weblate pins `django-cors-headers<4.8,>=4.7.0` and paperless-ngx pins `django-cors-headers~=4.7.0`.

weblate will be fixed by #440862, and paperless-ngx will be fixed by https://github.com/paperless-ngx/paperless-ngx/commit/48168df320b7caaae37c8ee8127c7483bb36fa48 in the next version, when it comes out.
