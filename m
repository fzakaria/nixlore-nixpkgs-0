From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: veloren
Date: Tue, 05 Aug 2025 00:24:46 +0000
Message-ID: <431034.c3152872011@nixpkgs.nixlore.dev>
In-Reply-To: <431034@nixpkgs.nixlore.dev>
References: <431034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431034#issuecomment-3152872011
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felbinger update your branch, you're still building veloren 0.16.0.

There's something wonky with that archive, in fact I had to restart the build a couple of times when building locally, once the hash even changed and then went back to the original value.

My bet is that gitlab is rate limiting this archive so much (because it's large) that a middlebox is closing the connection midway because it thinks it's broken.
