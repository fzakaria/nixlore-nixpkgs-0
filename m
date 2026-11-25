From: "cktiel" <cktiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librepods: Crashes when opening the QT panel
Date: Wed, 25 Nov 2026 13:51:51 +0000
Message-ID: <592302.c7164400513@nixpkgs.nixlore.dev>
In-Reply-To: <592302@nixpkgs.nixlore.dev>
References: <592302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592302#issuecomment-7164400513
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check this out:
https://github.com/librepods-org/librepods/issues/291

Run this and report back
`unset QT_STYLE_OVERRIDE && librepods`
