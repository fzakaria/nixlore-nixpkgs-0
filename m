From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poppler: 25.10.0 -> 26.06.0
Date: Thu, 21 May 2026 14:13:10 +0000
Message-ID: <521663.c4509115751@nixpkgs.nixlore.dev>
In-Reply-To: <521663@nixpkgs.nixlore.dev>
References: <521663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521663#issuecomment-4509115751
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Poppler currently fails to build on `darwin` due to some errors. This can probably be fixed by setting some build flags for C++. I have too little experience on `darwin` though so help with that would be appreciated. Going to mark this as ready-for-review since most of the dependencies are either already working or patched to work with the latest version of poppler.
