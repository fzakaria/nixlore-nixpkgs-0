From: "karimKandil0" <karimKandil0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: skip flaky test017-syncreplication-refresh
Date: Wed, 06 May 2026 08:48:29 +0000
Message-ID: <516445.c4386423412@nixpkgs.nixlore.dev>
In-Reply-To: <516445@nixpkgs.nixlore.dev>
References: <516445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516445#issuecomment-4386423412
X-GitHub-Login: karimKandil0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting that I have a setup where test017 passes but test018 fails.

most tests seem to have the same issue as test017, so its hit or miss each rebuild; its just whackamole now. disabling all tests isnt a good idea at all but its the workaround till the core problem is fixed. 

https://github.com/matteo-pacini/nixos-configs/commit/e3ad52764acddb609ded5c8ddcc8748ee2e1aa25
