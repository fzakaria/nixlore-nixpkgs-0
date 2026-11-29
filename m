From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio-client: drop
Date: Sun, 29 Nov 2026 11:13:18 +0000
Message-ID: <594622.c7254962790@nixpkgs.nixlore.dev>
In-Reply-To: <594622@nixpkgs.nixlore.dev>
References: <594622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594622#issuecomment-7254962790
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Package removals should not get a Nixpkgs release note, [a throwing alias should be added instead](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#steps-to-remove-a-package-from-nixpkgs).

Source: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#release-notes-1

I think this makes much sense since we really don't need to tell people what is removed. Those that need to know will hit the throw and for everyone else it just ballons the release notes without any relevance for them.
