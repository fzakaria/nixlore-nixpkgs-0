From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mastodon: 'SMTP-AUTH requested but missing user name' with smtp.authenticate = false
Date: Tue, 03 Mar 2026 15:06:11 +0000
Message-ID: <489109.c3991677444@nixpkgs.nixlore.dev>
In-Reply-To: <489109@nixpkgs.nixlore.dev>
References: <489109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489109#issuecomment-3991677444
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I mean that my postfix is configured to allow email relay from localhost without auth. That's what I expected `authenticate = false` to do.

In the end I resorted to a probably more secure approach (I authenticate to the remote SMTP server directly, without postfix relay in the middle).
