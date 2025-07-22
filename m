From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/szurubooru: load secrets with systemd credentials + config permissions
Date: Tue, 22 Jul 2025 19:30:49 +0000
Message-ID: <427525.r3044304434@nixpkgs.nixlore.dev>
In-Reply-To: <427525@nixpkgs.nixlore.dev>
References: <427525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427525#pullrequestreview-3044304434
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! I didn't know about LoadCredential but it looks appropriate here indeed. I tested on my instance and I found a bug on unstable due to python version. I will fix as soon as possible because the module cannot be used at this time.
