From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openrgb: dynamic linking to libnvidia-api.so is not working by default
Date: Wed, 21 Jan 2026 12:51:44 +0000
Message-ID: <482240.c3777984560@nixpkgs.nixlore.dev>
In-Reply-To: <482240@nixpkgs.nixlore.dev>
References: <482240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482240#issuecomment-3777984560
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `autoAddDriverRunpath` to the `nativeBuildInputs` of `openrgb` should enough to fix this issue.
