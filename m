From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shotcut: Fails to launch
Date: Sun, 21 Jun 2026 22:14:28 +0000
Message-ID: <533958.c4763450264@nixpkgs.nixlore.dev>
In-Reply-To: <533958@nixpkgs.nixlore.dev>
References: <533958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533958#issuecomment-4763450264
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try running something like this `LD_DEBUG=libs shotcut 2>&1 > /tmp/shotcut-debug.log` and attach that file to a comment it'll be long, I am curious to see what is loading when as I am not aware of any other open issues like this here or upstream with v26.2.26.
