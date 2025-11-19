From: "HarisDotParis" <HarisDotParis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ansible-lint: build_failure: outdated dependency - ansible-compat>=25.8.0 not satisfied by version 25.1.5
Date: Wed, 19 Nov 2025 04:55:44 +0000
Message-ID: <460422.c3550804815@nixpkgs.nixlore.dev>
In-Reply-To: <460422@nixpkgs.nixlore.dev>
References: <460422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460422#issuecomment-3550804815
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think reverting is necessary. The issue here is @robsliwi and myself need some more experience with all the packages that are part of the Ansible stack. ansible-compat minor updates weren't backported which is why its old version collides with this newer ansible-lint version. I would rather prefer backporting ansible-compat updates so both packages match again on 25.05. All updates between ansible-compat v25.1.5 and current v25.11.0 are minor with no breaking changes and are thus backportable.
