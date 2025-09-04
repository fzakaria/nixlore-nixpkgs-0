From: "matejcik" <matejcik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uv: uv sync fails in docker when build backend is uv_build with a higher version
Date: Thu, 04 Sep 2025 10:43:39 +0000
Message-ID: <440101.c3253052463@nixpkgs.nixlore.dev>
In-Reply-To: <440101@nixpkgs.nixlore.dev>
References: <440101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440101#issuecomment-3253052463
X-GitHub-Login: matejcik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What happens when you rerun the script using `uv init --build-backend=uv` instead?

good hint
what happens is i get a different version constraint on `uv_build`, and the build works.

and in fact upstream uv 0.8.6 also fails when uv_build 0.8.14 is requested, so i made a mistake there

i'll investigate a little more before closing this report
