From: "coral-discord" <coral-discord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord packages now depend on insecure OpenSSL 1.1
Date: Thu, 30 Apr 2026 17:39:13 +0000
Message-ID: <513122.c4354727476@nixpkgs.nixlore.dev>
In-Reply-To: <513122@nixpkgs.nixlore.dev>
References: <513122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513122#issuecomment-4354727476
X-GitHub-Login: coral-discord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @FlameFlag , coral from discord here.

The OpenSSL 1.1 dep comes from an old module that we never ended up using on Linux, we're planning on removing this soon.

@elfenermarcell ,
While we actively support both versions, we've spent a lot of time lately on improving the Linux version. We're posting about it soon but suffice to say we believe the native client to be the one you want if you aim to use Go Live with your friends.
