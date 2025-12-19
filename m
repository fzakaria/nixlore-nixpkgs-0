From: "rumpelsepp" <rumpelsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gallia: 2.0.0b3 -> 2.0.1
Date: Fri, 19 Dec 2025 10:35:43 +0000
Message-ID: <472347.c3674539818@nixpkgs.nixlore.dev>
In-Reply-To: <472347@nixpkgs.nixlore.dev>
References: <472347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472347#issuecomment-3674539818
X-GitHub-Login: rumpelsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`more-itertools` can be dropped as a dependency. This is only required for a windows only module and Python < 3.12.
