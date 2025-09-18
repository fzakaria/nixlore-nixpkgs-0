From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libloot: fix custom yaml-cpp build
Date: Thu, 18 Sep 2025 20:30:05 +0000
Message-ID: <444052.c3309600283@nixpkgs.nixlore.dev>
In-Reply-To: <444052@nixpkgs.nixlore.dev>
References: <444052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444052#issuecomment-3309600283
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I opted to just override the fetchcontent source directory and let `libloot` build `yaml-cpp`.
