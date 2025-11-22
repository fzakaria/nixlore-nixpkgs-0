From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: patch imports for langchain v1
Date: Sat, 22 Nov 2025 09:17:39 +0000
Message-ID: <463538.c3566272167@nixpkgs.nixlore.dev>
In-Reply-To: <463538@nixpkgs.nixlore.dev>
References: <463538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463538#issuecomment-3566272167
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not upstream the patch and link to the PR here? I would assume they would want to migrate at some point

I doubt this will be very useful to them as they seem to be very specific about the dependencies they pin.

Despite that, I went ahead and tried to upstream the patch anyway, but the dependencies they specify don't even resolve for me, neither on `main` nor on `dev`, as some of their pins seem to be mutually incompatible.

And after having a closer look at their [licensing terms](https://github.com/open-webui/open-webui/blob/e0d5de16978786b8a7538adf1efcde5258f38faf/LICENSE) (that led us to mark this package as unfree) and more importantly their [CLA](https://github.com/open-webui/open-webui/blob/e0d5de16978786b8a7538adf1efcde5258f38faf/CONTRIBUTOR_LICENSE_AGREEMENT) (which AFAICT doesn't even guarantee that contributions to this project will receive the freedoms granted by the licensing terms), I certainly won't put any more effort into contributing to upstream. I hope that's understandable.
