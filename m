From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.580.1 -> 2.580.2
Date: Wed, 28 Oct 2026 21:56:05 +0000
Message-ID: <580145.c6481659896@nixpkgs.nixlore.dev>
In-Reply-To: <580145@nixpkgs.nixlore.dev>
References: <580145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580145#issuecomment-6481659896
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The jenkins-jobs-builder package is broken, so the tests don't work. It's not needed for Jenkins itself though.

I've found the reason. setuptools_80 was reverted to setuptools in pbr again, so jenkins-job-builder broke. I've changed it in #549608 and it was reverted in #554614 for no obvious reason ..

> This surely will not work ...
