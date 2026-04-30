From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs-slim (on staging)
Date: Thu, 30 Apr 2026 15:17:24 +0000
Message-ID: <515013.c4353723580@nixpkgs.nixlore.dev>
In-Reply-To: <515013@nixpkgs.nixlore.dev>
References: <515013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515013#issuecomment-4353723580
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg was able to reproduce that in https://logs.ofborg.org/?key=nixos/nixpkgs.514575&attempt_id=58120d9b-4237-49bc-928a-25af3c9bb1a6, though it seems to be x86_64-linux specific as the aarch64-linux variant succeeded (https://logs.ofborg.org/?key=nixos/nixpkgs.514575&attempt_id=7c7bcc55-557e-4d00-8911-df877cc1d8ca)
