From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: enable structuredAttrs
Date: Fri, 28 Aug 2026 07:20:44 +0000
Message-ID: <551467.c5449642872@nixpkgs.nixlore.dev>
In-Reply-To: <551467@nixpkgs.nixlore.dev>
References: <551467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551467#issuecomment-5449642872
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that after this is done, it might be useful to heavily rewrite cc-wrapper to better take advantage of bash arrays.

OT: I'm wondering in the back of my mind whether I might take a crack at this in nixpkgs as a stepping stone to build my confidence towards something more ambitious: has it ever been considered to rewrite it as a C program to minimise the latency impact on configure stages. Or is this a silly unachievable or already debunked idea?... :) My intuition tells me the wall clock time of the shell here is impact is significant over large closure rebuilds but I haven't gone in and measured yet. But you can 'see' it just in how long configure scripts take to run for small projects.

(Edit: after saying it out loud I realised there are 'obvious' potential showstoppers like shell hooks. But it still rings around in my mind a bit. Let me know if you're interested in discussing it more elsewhere).
