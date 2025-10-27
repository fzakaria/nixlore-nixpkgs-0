From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.10.4 -> 3.10.5
Date: Mon, 27 Oct 2025 01:54:37 +0000
Message-ID: <456046.c3449196451@nixpkgs.nixlore.dev>
In-Reply-To: <456046@nixpkgs.nixlore.dev>
References: <456046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456046#issuecomment-3449196451
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduces a new option `smtp_tls_enforce_sts_mx_patterns` (defaulting to yes) that relates to which domains an mail server may present certificates for. I assume this is a security fix.
