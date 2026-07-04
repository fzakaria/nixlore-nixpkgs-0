From: "fstracke" <fstracke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamlib: update hamlib to version 4.7.1
Date: Sat, 04 Jul 2026 14:46:58 +0000
Message-ID: <528494.c4882517889@nixpkgs.nixlore.dev>
In-Reply-To: <528494@nixpkgs.nixlore.dev>
References: <528494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528494#issuecomment-4882517889
X-GitHub-Login: fstracke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am very confused. Looking through the failed buildlogs, the package libtool is missing; but that package is being supplied in the nativeBuildInputs. Any Idea why this is failing @SuperSandro2000?
