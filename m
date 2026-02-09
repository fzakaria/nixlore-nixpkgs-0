From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 18:55:25 +0000
Message-ID: <487363.c3873378478@nixpkgs.nixlore.dev>
In-Reply-To: <487363@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#issuecomment-3873378478
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Last I checked in the 0.4x days external ABC did not work properly for Amaranth. Is there a reason to expect it is better? Is the additional copy a huge burden for nixpkgs?

It's the additional *copies*:

https://github.com/berkeley-abc/abc
https://github.com/YosysHQ/abc
https://github.com/The-OpenROAD-Project/abc/

Also, you have two copies in the same project: OpenROAD/yosys/abc and OpenROAD/abc.
https://github.com/The-OpenROAD-Project/OpenROAD/tree/master/third-party
https://github.com/The-OpenROAD-Project/yosys

Maybe it's not a burden but it's definitely not cool (for a Software Architect).
