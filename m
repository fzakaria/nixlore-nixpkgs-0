From: "Arun0A" <Arun0A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-statici18n: 2.6.0 -> 2.7.1
Date: Fri, 20 Mar 2026 15:24:12 +0000
Message-ID: <501630.c4099015847@nixpkgs.nixlore.dev>
In-Reply-To: <501630@nixpkgs.nixlore.dev>
References: <501630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501630#issuecomment-4099015847
X-GitHub-Login: Arun0A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream update [django-statici18n/compare/v2.6.0...v2.7.1](https://github.com/zyegfryed/django-statici18n/compare/v2.6.0...v2.7.1) introduces a change in Django requirements (from >=3.2 to >=4.2,<6.1), packages depending on older Django versions will break, and support for 5.0, 5.1 was removed and it causes build failures in dependent packages like `pretix`

is this expected due to upstream dropping support for older Django versions, or  updating/fixing the dependent packages alongside this bump should be considered?

otherwise, the update itself looks straightforward with added support for newer Django and Python versions.
