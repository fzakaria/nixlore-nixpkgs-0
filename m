From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: don't build tests if check is disabled
Date: Tue, 04 Nov 2025 08:23:49 +0000
Message-ID: <458164.c3484524880@nixpkgs.nixlore.dev>
In-Reply-To: <458164@nixpkgs.nixlore.dev>
References: <458164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458164#issuecomment-3484524880
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the test no longer fails to link on mingw since https://github.com/NixOS/nixpkgs/pull/455104

We still probably shouldn't build a test that isn't used, but i'll remove the (now-incorrect) comment.
