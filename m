From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: fix inline javascript escaping for xhtml
Date: Fri, 17 Jul 2026 19:01:51 +0000
Message-ID: <542970.c5006591566@nixpkgs.nixlore.dev>
In-Reply-To: <542970@nixpkgs.nixlore.dev>
References: <542970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542970#issuecomment-5006591566
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm the fix is working.

Apart from that why do you need to serve as xhtml? Serving as html should be sufficient, as the output files are `.html`

xhtml is way stricter, if that's legitimately needed we should also add a smoke test where we try to parse the manual with an xhtml parser to avoid it regressing with the next PR. 
Do you have some embedded or handheld device users who need to view the docs as xhtml?
