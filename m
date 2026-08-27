From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] top-level/{default,impure,stage}: simplify and reduce package-set evaluation overhead
Date: Thu, 27 Aug 2026 04:06:29 +0000
Message-ID: <543362.c5434236941@nixpkgs.nixlore.dev>
In-Reply-To: <543362@nixpkgs.nixlore.dev>
References: <543362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543362#issuecomment-5434236941
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qweered I am not so excited about this some because some of the optimizations IMO come at the cost of elegance and the code being readable. (Whereas getting rid of `res` is a pure win).

I think it would be good for you to try to separate out the parts you find most elegant first.
