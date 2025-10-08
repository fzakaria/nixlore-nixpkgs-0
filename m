From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gforth: 0.7.9_20230518 -> 0.7.9_20251001
Date: Wed, 08 Oct 2025 15:38:28 +0000
Message-ID: <449792.c3382156032@nixpkgs.nixlore.dev>
In-Reply-To: <449792@nixpkgs.nixlore.dev>
References: <449792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449792#issuecomment-3382156032
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried investigating the `gbforth` build failure and it seems to be an upstream issue. From what I gathered, `gbforth` is using a word (`leave-sp`) that got removed from `gforth`.

I created an issue about this; https://github.com/ams-hackers/gbforth/issues/345
