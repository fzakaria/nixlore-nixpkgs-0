From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: Enable full LTO for release profile
Date: Mon, 22 Sep 2025 21:50:01 +0000
Message-ID: <445322.c3321601981@nixpkgs.nixlore.dev>
In-Reply-To: <445322@nixpkgs.nixlore.dev>
References: <445322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445322#issuecomment-3321601981
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should probably leave the strip step to the strip hook done by stdenv. That makes it more consistent if we want to do things like separatedebuginfo
