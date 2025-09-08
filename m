From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd_3_4: remove
Date: Mon, 08 Sep 2025 17:57:38 +0000
Message-ID: <435349.c3267335203@nixpkgs.nixlore.dev>
In-Reply-To: <435349@nixpkgs.nixlore.dev>
References: <435349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435349#issuecomment-3267335203
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Patroni is a widely used module. How do we make it continue working?

This is a matter of upkeep being overdue. The right course of action is to upgrade etcd on dependencies.

It's also possible to cherry-pick etcd_3_4 and use it from your fork. But that comes with other issues. (Lack of security updates, features, etc.)
