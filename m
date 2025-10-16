From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: how to handle 'external' dependencies?
Date: Thu, 16 Oct 2025 21:36:37 +0000
Message-ID: <452721.c3412949804@nixpkgs.nixlore.dev>
In-Reply-To: <452721@nixpkgs.nixlore.dev>
References: <452721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452721#issuecomment-3412949804
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> --suffix will let you install the version of the dependency you want by adding it to the PATH, but will still work if it's not present, at the cost of that behavior introducing a potential hard-to-reproduce issue.

`propagatedBuildInputs` is a good way to force deps to be present in the environment IMO.
