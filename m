From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdovi: 3.3.1 -> 3.4.0
Date: Thu, 10 Dec 2026 17:18:04 +0000
Message-ID: <599630.c7594187835@nixpkgs.nixlore.dev>
In-Reply-To: <599630@nixpkgs.nixlore.dev>
References: <599630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599630#issuecomment-7594187835
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210171804.675MQMYvvXhNzyjVdt8lG9o7HLGURn8qReDiz6QK0Eg@z>

> Perhaps worth two commits, one to remove the cargo lock, and another for the update

The previous version (3.3.1) doesn't have a lockfile, so the version update would need to come first. And that would mean regenerating a lockfile just to delete it in the following commit.
