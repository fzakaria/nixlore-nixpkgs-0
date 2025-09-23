From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laszip_2: build with autoreconfHook
Date: Tue, 23 Sep 2025 16:16:46 +0000
Message-ID: <445081.r3258759447@nixpkgs.nixlore.dev>
In-Reply-To: <445081@nixpkgs.nixlore.dev>
References: <445081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445081#pullrequestreview-3258759447
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was slightly worried. Building with autotools means the cmake files would not be installed. However, turns out cmake files were never installed to begin with. It'd be nice to have, that way there'd be less guessing about include paths. But alas, it is what it is, and in this case autotools build probably won't break much.
