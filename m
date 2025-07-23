From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsoup_2_4: mark vulnerable
Date: Wed, 23 Jul 2025 19:10:03 +0000
Message-ID: <427813.c3109818309@nixpkgs.nixlore.dev>
In-Reply-To: <427813@nixpkgs.nixlore.dev>
References: <427813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427813#issuecomment-3109818309
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole thing of the `webkitgtk_4_0` is to depend on `libsoup_2_4`, no we can not get rid of that dep. Things should move to a higher ABI of webkitgtk (like `webkitgtk_4_1`, or ideally `webkitgtk_6_0`).
