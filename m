From: "wvhulle" <wvhulle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security.pam.services: fprintd fingerprint authentication fails after suspend/resume due to stale PAM sessions in screen locker
Date: Wed, 20 May 2026 17:09:54 +0000
Message-ID: <432276.c4500769303@nixpkgs.nixlore.dev>
In-Reply-To: <432276@nixpkgs.nixlore.dev>
References: <432276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432276#issuecomment-4500769303
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes power down hook is easiest. Ultimately fprint Pam needs to patched upstream but it's hard to get things upstreamed there these days. It's a c bug.
