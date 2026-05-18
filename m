From: "ferguscollins" <ferguscollins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libretro: add melonDS DS core
Date: Mon, 18 May 2026 09:55:53 +0000
Message-ID: <521417.c4476494702@nixpkgs.nixlore.dev>
In-Reply-To: <521417@nixpkgs.nixlore.dev>
References: <521417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521417#issuecomment-4476494702
X-GitHub-Login: ferguscollins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a quick look at lunch and the part of the build related to the functions used in this repo seem to be working correctly, and this is entirely down to the build being with `--option sandbox true` which denies internet access inside the cmake, preventing fetch. Do either of you have an example core I can look at to see how to get around this?

There is a PR in the melonds-ds repo itself to change the clone to a http get request but this would not resolve this issue: https://github.com/JesseTG/melonds-ds/pull/238
