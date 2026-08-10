From: "amusingimpala75" <amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtommath: expose mp_set_double on darwin
Date: Mon, 10 Aug 2026 20:14:10 +0000
Message-ID: <533430.c5245443116@nixpkgs.nixlore.dev>
In-Reply-To: <533430@nixpkgs.nixlore.dev>
References: <533430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533430#issuecomment-5245443116
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay instead of checking the system in the `package.nix` I moved it into the macro define. I still don't think it is sound to make it unconditionally remove the branch no matter the platform, so I hope this is acceptable as it does remove the conditional in the nix code.
