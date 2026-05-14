From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prowlpy: 1.1.5 -> 2.0.0
Date: Thu, 14 May 2026 20:22:31 +0000
Message-ID: <518879.c4454425910@nixpkgs.nixlore.dev>
In-Reply-To: <518879@nixpkgs.nixlore.dev>
References: <518879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518879#issuecomment-4454425910
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe a better solution would be to make the httpx setup hook unset `SSL_CERT_FILE` (or otherwise handle a non-existent `$SSL_CERT_FILE`) only if whatever the variable points to actually doesn't exist or is equal to `/no-cert-file.crt`, specifically.

Yes, the current setup hook is bullshit.
@FliegendeWurst @timbertson @flokli Please fix asap.
