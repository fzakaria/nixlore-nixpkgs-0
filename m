From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: fix build on darwin
Date: Tue, 24 Nov 2026 21:38:08 +0000
Message-ID: <592677.c7145190007@nixpkgs.nixlore.dev>
In-Reply-To: <592677@nixpkgs.nixlore.dev>
References: <592677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592677#issuecomment-7145190007
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue after tinkering in the gha runner, java segfaults without a HOME on darwin during versionCheckHook
