From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove assert on linux
Date: Thu, 24 Jul 2025 11:13:31 +0000
Message-ID: <427219.c3113058893@nixpkgs.nixlore.dev>
In-Reply-To: <427219@nixpkgs.nixlore.dev>
References: <427219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427219#issuecomment-3113058893
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The specific problem we are seeing is that `linux-rpi` sets `extraMeta.platforms`, which apparently causes a lot more to be evaluated before being able to trigger the "unsupported system" error that is intended here.~~

I don't quite understand why this doesn't throw in #426629, though.
