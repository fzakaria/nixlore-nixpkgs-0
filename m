From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: add optional nushell, powershell, elvish and fig completions
Date: Sat, 13 Sep 2025 06:36:48 +0000
Message-ID: <440124.c3287675591@nixpkgs.nixlore.dev>
In-Reply-To: <440124@nixpkgs.nixlore.dev>
References: <440124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440124#issuecomment-3287675591
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would recommend not adding the powershell, elvish, and fig bindings until `installShellCompletions` support them. Otherwise there isn't really a point to having them. They will be in the derivation output, but no one will use them unless they really care to manually configure them.

Sure
