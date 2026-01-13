From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.beets: use fixed-point arguments
Date: Tue, 13 Jan 2026 10:10:37 +0000
Message-ID: <477084.c3743464345@nixpkgs.nixlore.dev>
In-Reply-To: <477084@nixpkgs.nixlore.dev>
References: <477084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477084#issuecomment-3743464345
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe the `pluginOverrides` attr should be removed?

I don't think so. It is still way more comfortable to configure built in plugins via `.override` and not via `.overrideAttrs` or `.overridePythonAttrs` interface. Also that would be a hard API breakage and I'm sure people are using this API.
