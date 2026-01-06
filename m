From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Tue, 06 Jan 2026 16:48:50 +0000
Message-ID: <477149.c3715458705@nixpkgs.nixlore.dev>
In-Reply-To: <477149@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#issuecomment-3715458705
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the suggestion @Sigmanificient , I'm not sure about the full list of those, so I wrote only `optional-dependencies` and `format`. When you linked https://github.com/NixOS/nixpkgs/pull/271387/changes#diff-c263b18f23de7c1f00ed846783c3b977718aae8cdfdd89fc82adcf365d1d8bebR107-R120 I wasn't sure what is the full list of attributes.

You can find them by seeing both `excludeDrvArgNames` and `passthru`, and see if their intersections are referenced as `finalAttrs.passthru.${name}` somewhere elde inside `extendDrvArgs`.

As GitHub mobile is suffering from https://github.com/orgs/community/discussions/181590 , could someone help me start a review comment thread targeting lines from `NOTE:` to the end of the argument list? I will be able to post a suggestion then.
