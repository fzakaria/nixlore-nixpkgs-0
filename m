From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {deprecated-crypt-alternative,standard-crypt}: init at 3.13.0
Date: Mon, 10 Nov 2025 19:12:17 +0000
Message-ID: <459829.c3513487327@nixpkgs.nixlore.dev>
In-Reply-To: <459829@nixpkgs.nixlore.dev>
References: <459829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459829#issuecomment-3513487327
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking at this build failure and I tried Implementing the same test without the Python `crypt` module, by using `mkpasswd` cli tool. Maybe This can be used while waiting for the python packages to get fixed.

Here is my commit: https://github.com/pineapplehunter/nixpkgs/commit/8456f8a8cb115f3687d4d69b6d85f878bcdfa050
