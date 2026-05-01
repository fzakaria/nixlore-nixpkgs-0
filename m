From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shunit2: drop resholve.mkDerivation, use makeWrapper
Date: Fri, 01 May 2026 13:01:36 +0000
Message-ID: <515214.r4211203716@nixpkgs.nixlore.dev>
In-Reply-To: <515214@nixpkgs.nixlore.dev>
References: <515214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515214#pullrequestreview-4211203716
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is ~nonsense. shunit2 is a sourceable library; an exec wrapper breaks it.
