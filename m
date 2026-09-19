From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docs: what to do with commonmark directives?
Date: Sat, 19 Sep 2026 13:29:46 +0000
Message-ID: <560490.c5742272582@nixpkgs.nixlore.dev>
In-Reply-To: <560490@nixpkgs.nixlore.dev>
References: <560490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560490#issuecomment-5742272582
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What a rabbit whole ^^. Thank you very much for taking this effort ❤️ 

> The creator of Sätteri said that it currently does not parse anonymous directives, since she aimed for parity with remark-directive, but said that she would be happy to support it if it is part of a spec. The problem is, I think, that there isn't really an authoritative spec.

Maybe you can link to the initial proposal; Adding support for anonymous directives would make the parser more error resistant (better UX) and there is an argument that remark-directives also got it wrong. Also: adding would not break remark compatibility.

Alternatively we could also open a PR to remark-directives first, so sätteri would follow.

Maybe she is open to it. If not, we can keep maintaining the additional preprocessing step for now.
