From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Thu, 18 Sep 2025 16:16:53 +0000
Message-ID: <440943.c3308374713@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#issuecomment-3308374713
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What you're suggesting in your code though isn't subtyping but a type with a parameter, which is not the same.

Right :+1:  might have used the wrong terminology. Do you see any purpose in connecting these types as demonstrated.
Having structured arguments, that could be extended by future constraints, i.e `subnet` and so on. Or am i over complicating things? I am trying to be careful considering future extensions, since networking is complex.

> I guess it might simplify a type merging implementation, but also that's a lot to ask for a feature that I don't think will be used

@haylinmoore 
Do you have any numbers how many options currently (roughly) use some form of types.str and would benefit from this?
