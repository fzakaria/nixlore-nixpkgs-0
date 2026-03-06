From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltrace: 0.7.91 -> 0.8.1
Date: Fri, 06 Mar 2026 02:28:49 +0000
Message-ID: <451132.c4009137113@nixpkgs.nixlore.dev>
In-Reply-To: <451132@nixpkgs.nixlore.dev>
References: <451132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451132#issuecomment-4009137113
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda upstream changed the output formatting in https://gitlab.com/cespedes/ltrace/-/commit/6645e9ad64d1d1c5a1d59432e59020c0d6488fa6 and didn't update the tests so very many of them fail.

The tests have never been corrected to match, so the test suite can't have been working and isn't being maintained.

`doCheck = false` time?
