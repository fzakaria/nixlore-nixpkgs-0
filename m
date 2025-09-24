From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-i18nfield: 1.10.2 -> 1.11.0
Date: Wed, 24 Sep 2025 16:22:42 +0000
Message-ID: <440363.c3329758556@nixpkgs.nixlore.dev>
In-Reply-To: <440363@nixpkgs.nixlore.dev>
References: <440363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440363#issuecomment-3329758556
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hno runs normal jobs with 2 cores, and personally I partition my builders to no more than 10–16 cores per job these days, depending on the overall CPU layout. Lots of projects out there run their tests against GHA, which is limited to 4 cores these days iirc, so I'm often having a hard time reporting races in the tests upstream.
