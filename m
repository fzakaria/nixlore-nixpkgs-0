From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indilib: 2.1.6 -> 2.1.9; indi-3rdparty: 2.1.6.2 -> 2.1.9
Date: Thu, 08 Jan 2026 21:34:58 +0000
Message-ID: <472825.c3725939083@nixpkgs.nixlore.dev>
In-Reply-To: <472825@nixpkgs.nixlore.dev>
References: <472825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472825#issuecomment-3725939083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to disable some more things for darwin:

> indilib> no installcheck target in Makefile, doing nothing
