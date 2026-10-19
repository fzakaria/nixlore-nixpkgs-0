From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ntfy-sh: fix integer interpolation + basic nginx configuration
Date: Mon, 19 Oct 2026 09:13:27 +0000
Message-ID: <575693.c6263778245@nixpkgs.nixlore.dev>
In-Reply-To: <575693@nixpkgs.nixlore.dev>
References: <575693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575693#issuecomment-6263778245
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@neobrain that seems acceptable in both cases :) It seems I was just very "lucky" to have picked those out, that _ONLY_ set the nginx virtualhosts configuration, and _nothing_ else. So I've just added `lib.mkDefault` to both cases, which should be fine :)
