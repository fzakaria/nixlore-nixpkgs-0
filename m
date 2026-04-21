From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: fix cross runtime behavior
Date: Tue, 21 Apr 2026 18:31:38 +0000
Message-ID: <512114.c4290906556@nixpkgs.nixlore.dev>
In-Reply-To: <512114@nixpkgs.nixlore.dev>
References: <512114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512114#issuecomment-4290906556
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cab404 ah the prePatch was not conditional, but it is now, I've also put the check into a variable so it's easier to read

`isCross = (stdenv.hostPlatform != stdenv.buildPlatform);`
