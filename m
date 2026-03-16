From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mumble: 1.5.939 -> 1.6.0-alpha2
Date: Mon, 16 Mar 2026 20:17:24 +0000
Message-ID: <495932.c4070347147@nixpkgs.nixlore.dev>
In-Reply-To: <495932@nixpkgs.nixlore.dev>
References: <495932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495932#issuecomment-4070347147
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've added some more options disabling bundled libraries. I couldn't disable bundled SOCI by using `-D bundled-soci=OFF`. I'm getting this error during the configure phase. Not sure what's wrong since soci was added to buildInputs.

Fixed it with https://github.com/mumble-voip/mumble/pull/7122
