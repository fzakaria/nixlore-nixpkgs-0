From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic-greeter: allow empty passwords
Date: Fri, 24 Apr 2026 08:07:03 +0000
Message-ID: <513014.c4311630916@nixpkgs.nixlore.dev>
In-Reply-To: <513014@nixpkgs.nixlore.dev>
References: <513014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513014#issuecomment-4311630916
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Auto-login already works. But if you have an empty password (say in the ISO), once your session gets locked, simply pressing enter with an empty text field will **not** log you in because PAM won't allow empty passwords. So you get stuck, which is bad.
