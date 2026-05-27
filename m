From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gen_js_api: 1.1.5 -> 1.1.7
Date: Wed, 27 May 2026 00:38:50 +0000
Message-ID: <452596.c4550229473@nixpkgs.nixlore.dev>
In-Reply-To: <452596@nixpkgs.nixlore.dev>
References: <452596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452596#issuecomment-4550229473
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the relevant constraint here is:
~~~
  "ppxlib" {>= "0.37"}
~~~
