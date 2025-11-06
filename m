From: "jvoisin" <jvoisin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.05] mat2: fails to build
Date: Thu, 06 Nov 2025 20:19:46 +0000
Message-ID: <458168.c3499241218@nixpkgs.nixlore.dev>
In-Reply-To: <458168@nixpkgs.nixlore.dev>
References: <458168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458168#issuecomment-3499241218
X-GitHub-Login: jvoisin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you expect that 0xacab will disappear soon, or it just won't be receiving new updates?

The main repository for mat2 moved from [0xacab](https://0xacab.org/jvoisin/mat2) to [github](https://github.com/jvoisin/mat2), for multiple reasons. First, because the web is a terrible place, 0xacab has to deal with abuses in various shapes and forms, and the easiest way to mitigate it is to make it non-trivial to register an account on the platform. Unfortunately, this makes it harder for people to report issues, or to contribute to mat2. Second, running computers is expensive, and I'd rather burn Microsoft's money than [riseup](https://riseup.org/)'s one. Third, Gitlab is becoming bloated and confusing, especially for such a small project as mat2. I'm not particularly happy about the move, as I'd rather use/depend on non-profit owned/operated infrastructure than an evil megacorp one, but it was a pragmatic decision. Worse case, I moved it once, I can always move it somewhere else in the future if needed.
