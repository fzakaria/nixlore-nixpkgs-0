From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eas-cli: fix missing commands
Date: Fri, 29 May 2026 23:14:16 +0000
Message-ID: <512975.c4580578920@nixpkgs.nixlore.dev>
In-Reply-To: <512975@nixpkgs.nixlore.dev>
References: <512975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512975#issuecomment-4580578920
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the release of eas-cli 20.0.0 impact this at all? I was going to do what I thought would be a simple version bump until I saw this issue. The Expo doc tutorials and such don't currently work with the version in nixpkgs.

I tested that this change is both compatible and necessary for 20.0.0. Here's the changes: https://github.com/NixOS/nixpkgs/commit/e55891f4ad9f7df23be8ae5a8a5b7b0f4e9c44a4
