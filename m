From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] LibreSSL: 4.0.0 -> 4.0.1, 4.1.0 -> 4.1.1, delete unsupported 3.9
Date: Thu, 02 Oct 2025 21:12:02 +0000
Message-ID: <448075.c3363071048@nixpkgs.nixlore.dev>
In-Reply-To: <448075@nixpkgs.nixlore.dev>
References: <448075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448075#issuecomment-3363071048
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see it got tagged 

> This PR causes rebuilds for all NixOS tests and should normally target the staging branches

The CVE description says

> Although the consequences of a successful exploit of this vulnerability could be severe, the probability that the attacker would be able to perform it is low. Besides, password based (PWRI) encryption support in CMS messages is very rarely used. For that reason the issue was assessed as Moderate severity according to our Security Policy.

So I think it’s fine to target staging for this, let me rebase it then.
