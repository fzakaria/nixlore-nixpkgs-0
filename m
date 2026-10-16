From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored OpenSSL libraries
Date: Fri, 16 Oct 2026 09:49:20 +0000
Message-ID: <570550.c6212821354@nixpkgs.nixlore.dev>
In-Reply-To: <570550@nixpkgs.nixlore.dev>
References: <570550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570550#issuecomment-6212821354
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rechecked all of these against `staging-next`, where nixpkgs updated to 3.5.9. All that were previously 3.5.8 are now 3.5.9, suggesting those are indeed dependent on the openssl version in nixpkgs rather than upstream and can probably be ticked off.
