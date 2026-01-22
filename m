From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: set pname and version
Date: Thu, 22 Jan 2026 06:11:53 +0000
Message-ID: <482448.c3782670767@nixpkgs.nixlore.dev>
In-Reply-To: <482448@nixpkgs.nixlore.dev>
References: <482448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482448#issuecomment-3782670767
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pname` should be the just the upsteam package name, thinks like variant, wrapped and ecosystem should be added to `name`, which is already done in this case.
