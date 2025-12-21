From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn2: fix cygwin build
Date: Sun, 21 Dec 2025 01:36:48 +0000
Message-ID: <472851.c3678339418@nixpkgs.nixlore.dev>
In-Reply-To: <472851@nixpkgs.nixlore.dev>
References: <472851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472851#issuecomment-3678339418
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought this would have to go to staging because of the new attribute, but `configureFlags` is defaulted in stdenv, so I moved this to master.
