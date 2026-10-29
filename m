From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: use the host CA bundle like openssl
Date: Thu, 29 Oct 2026 21:07:53 +0000
Message-ID: <576513.r5704980038@nixpkgs.nixlore.dev>
In-Reply-To: <576513@nixpkgs.nixlore.dev>
References: <576513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576513#pullrequestreview-5704980038
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `if ((file = nix_cert_file_env()) == NULL)` assignment inside a condition is a bit cryptic for my taste, I would have put it on a separate line, but it works and we should merge this sooner rather than later, so LGTM.

Reviewed-by: ruuda <ruuda@users.noreply.github.com>
