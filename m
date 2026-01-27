From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cmdliner: 1.1.0 -> 2.1.0
Date: Tue, 27 Jan 2026 23:45:18 +0000
Message-ID: <484414.c3808146017@nixpkgs.nixlore.dev>
In-Reply-To: <484414@nixpkgs.nixlore.dev>
References: <484414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484414#issuecomment-3808146017
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that using `versionOlder` this way was not what I had intended. If anyone has a bright idea of how to make this version constraint more idiomatic, please let me know.

I'm thinking using `versionAtLeast ocaml.version "5.4.0"`, but then I will still need to find all of the packages which need to be locked at `cmdliner_1_3`. Going to take a break and come back.
