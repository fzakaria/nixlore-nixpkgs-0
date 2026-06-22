From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: provide default plugins per Maven version to buildMavenPackage
Date: Mon, 22 Jun 2026 11:28:19 +0000
Message-ID: <527061.c4767774701@nixpkgs.nixlore.dev>
In-Reply-To: <527061@nixpkgs.nixlore.dev>
References: <527061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527061#issuecomment-4767774701
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After this change they are supplied by the defaultPluginsRepository, so will not be downloaded by the dependency FOD and thus not end up being part of the hash.

I thought they were still added to the dependency FOD. I'll have a closer look later.
