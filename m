From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp3,ngtcp2: fix static build
Date: Sun, 28 Sep 2025 05:50:09 +0000
Message-ID: <445602.c3342339472@nixpkgs.nixlore.dev>
In-Reply-To: <445602@nixpkgs.nixlore.dev>
References: <445602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445602#issuecomment-3342339472
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would, but it changes the flags for the non-static packages, causing a mass rebuild. For that reason it was my plan to do that as a cleanup in staging.
