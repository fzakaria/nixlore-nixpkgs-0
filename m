From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] quartus-prime-lite.unwrapped: rewrite using exposed passthru attributes
Date: Fri, 07 Aug 2026 07:40:59 +0000
Message-ID: <546323.c5214014565@nixpkgs.nixlore.dev>
In-Reply-To: <546323@nixpkgs.nixlore.dev>
References: <546323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546323#issuecomment-5214014565
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2. The deviceIds attrset that maps from friendly device name to ID feels a bit pointless. I think I'd prefer if the expression interface is the device IDs.

I thought about that too, and I wasn't sure because this is an API breakage, _and_ I too find the "friendliness" of the attribute names to be worth it in comparison to the attribute values. Removing this translation table would require users to read the file names of the `.qdz` downloaded files on the web download pag - a somewhat tedious task if you ask me.
