From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.xmlm: set pname instead of name
Date: Wed, 28 Jan 2026 07:36:55 +0000
Message-ID: <484539.c3809535523@nixpkgs.nixlore.dev>
In-Reply-To: <484539@nixpkgs.nixlore.dev>
References: <484539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484539#issuecomment-3809535523
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to fix missing and incorrect `pname` and `version` to fix the metadata included in our package.json which gets used by services like repology, see [here](https://repology.org/projects/?search=ocaml%3Aocaml5&maintainer=&category=&inrepo=&notinrepo=&repos=&families=&repos_newest=&families_newest=) for some incorrect data which im trying to fix with this.
