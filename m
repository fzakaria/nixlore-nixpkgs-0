From: "luc1evln" <luc1evln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option to define worker processes
Date: Wed, 21 Oct 2026 13:53:22 +0000
Message-ID: <574444.c6317805952@nixpkgs.nixlore.dev>
In-Reply-To: <574444@nixpkgs.nixlore.dev>
References: <574444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574444#issuecomment-6317805952
X-GitHub-Login: luc1evln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needs revision @Ma27 @leona-ya

error: cannot coerce an integer to a string: 18
when using a positive integer

and

error: A definition for option \`services.nginx.workerProcesses' is not of type \`positive integer, meaning >0, or value "auto" (singular enum)'. TypeError: The option \`services.nginx.workerProcesses\` is neither a value of type \`positive integer, meaning >0\` nor \`value "auto" (singular enum)\`, Definition values:
       - In \`/nix/store/xjxw6sab32ybn04hg7dk6c7ghda62kvx-source/devices/umbra/services/proxy': "18"
       
when using a string
