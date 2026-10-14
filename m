From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt: preserve and verify the signed Darwin bundle
Date: Wed, 14 Oct 2026 03:33:16 +0000
Message-ID: <573413.c6160276538@nixpkgs.nixlore.dev>
In-Reply-To: <573413@nixpkgs.nixlore.dev>
References: <573413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573413#issuecomment-6160276538
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#573865

I tracked down the root cause: running the app during `versionCheck` causes macOS to attach the protected `com.apple.macl` xattr.

Closing this in favor of that approach. Thanks for the inspiration.
