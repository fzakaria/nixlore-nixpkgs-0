From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDartApplication: fix regression with broken LD_LIBRARY_PATH of several dart/flutter apps
Date: Thu, 03 Dec 2026 14:43:45 +0000
Message-ID: <597053.c7381930826@nixpkgs.nixlore.dev>
In-Reply-To: <597053@nixpkgs.nixlore.dev>
References: <597053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597053#issuecomment-7381930826
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, the diff looks good. I didn't exhaustively test all affected packages and apparently I picked some that are not (obviously) affected by this (e.g. `commet-chat` runs fine at first glance even without this fix).
