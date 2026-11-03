From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Tue, 03 Nov 2026 11:11:02 +0000
Message-ID: <581583.c6602271755@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6602271755
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintainermode seems more focused on the PR backlog than on the state each package (which nixkeeper is).

There is a larger discussion to be had about whether we want to encode lingering intent or context when setting `meta.broken`. This could maybe be addressed now that `meta.problems` is slowly taking shape. There is a difference between e.g. 

* "broken, unclear whether darwin should even be a supported platform"
* "broken, waiting for upstream"
* "broken, has no darwin maintainer"
