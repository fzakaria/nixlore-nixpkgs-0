From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway: coredump starting around mid Sept 2025
Date: Wed, 15 Oct 2025 18:29:46 +0000
Message-ID: <449198.c3407750530@nixpkgs.nixlore.dev>
In-Reply-To: <449198@nixpkgs.nixlore.dev>
References: <449198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449198#issuecomment-3407750530
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same issue using sway + greetd.

It worked just fine on revision `8eaee110344796db060382e15d3af0a9fc396e0e`, but after upgrade to `0b4defa2584313f3b781240b29d61f6f9f7e0df3` it seems to be randomly crashing with a coredump.

I'm not really figured out why it happens, but oftentimes it happens when I'm not using my desktop as such, but I have programs running. Ie. I've never seen it happen, only returned to my PC seeing that it has crashed. I would _love_ to bisect it, but that's kind of hard with no way of reproducing.

I can use my PC for HOURS before it happens.
