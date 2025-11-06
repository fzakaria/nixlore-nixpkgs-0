From: "picostove" <picostove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Thu, 06 Nov 2025 00:31:04 +0000
Message-ID: <452306.c3494257086@nixpkgs.nixlore.dev>
In-Reply-To: <452306@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#issuecomment-3494257086
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a representative Fortran package I could build with `flang`, beyond just building the compiler?

My goto would be openblas, but that doesn't look trivial to override. The other big ones would be numpy and scipy as long as meson is new enough (1.9.0 I think?)
