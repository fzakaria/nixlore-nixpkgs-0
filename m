From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.CryptOpenSSLRSA: 0.35 -> 0.41
Date: Tue, 21 Jul 2026 03:01:07 +0000
Message-ID: <540832.c5029688361@nixpkgs.nixlore.dev>
In-Reply-To: <540832@nixpkgs.nixlore.dev>
References: <540832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540832#issuecomment-5029688361
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`spamassassin` failure is due to https://github.com/NixOS/nixpkgs/pull/544040
`MojoSAML` is incompatibility with newer `RSA`, we have to patch it to explicitly select the right padding. The patch is posted upstream but considering a rather calm project git history I don't have high hopes for it to be reviewed or merged there: https://github.com/jberger/Mojo-SAML/pull/10
