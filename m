From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.acme: add settings to enable external account binding
Date: Sun, 01 Mar 2026 21:07:54 +0000
Message-ID: <491332.c3981029519@nixpkgs.nixlore.dev>
In-Reply-To: <491332@nixpkgs.nixlore.dev>
References: <491332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491332#issuecomment-3981029519
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kanashimia I agree with closing this and using what you proposed instead to achieve EAB support, but I do think calling this slop is a little harsh. Hard coding TLS as the challenge is a mistake but LEGO_EAB_HMAC_FILE is a valid name (all env vars can be suffixed this way) and the rest of the code seems fine to me.

Perhaps the best thing to do is document the solution in the NixOS manual.
