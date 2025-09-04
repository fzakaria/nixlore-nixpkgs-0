From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: 0.16.4 -> 0.17.0
Date: Thu, 04 Sep 2025 12:12:29 +0000
Message-ID: <440115.c3253402048@nixpkgs.nixlore.dev>
In-Reply-To: <440115@nixpkgs.nixlore.dev>
References: <440115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440115#issuecomment-3253402048
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look good and livebook seems to work fine.

[Changelog](https://github.com/livebook-dev/livebook/releases/tag/v0.17.0) says the only new thing is some CLI support for Teams.

To test, I ran the following and evaluated some of the notebooks under the Learn tab:

```
LIVEBOOK_PORT=8082 LIVEBOOK_IFRAME_PORT=8083 nix run github:r-ryantm/nixpkgs/auto-update/livebook#livebook start
```
