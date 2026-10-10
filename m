From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/types: move lib.types to nixpkgs manual
Date: Sat, 10 Oct 2026 14:23:00 +0000
Message-ID: <572481.c6098471909@nixpkgs.nixlore.dev>
In-Reply-To: <572481@nixpkgs.nixlore.dev>
References: <572481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572481#issuecomment-6098471909
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > as normal subpart of lib
> 
> Did you consider putting it as a subsection of the module system section instead? Putting the three module system sublibs together would help a bit with building an understanding that they are related.
> 
> Blending them into the other sublibs loses that architectural insight.

Yeah i have more PRs for that lined up. The insight is that reference documentation should be close to the code.
We need to rebuild the mental model around it. We should land that together with: https://github.com/NixOS/nixpkgs/pull/240531
