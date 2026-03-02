From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/packages-info: add pname fallback
Date: Mon, 02 Mar 2026 12:07:06 +0000
Message-ID: <480323.c3983987829@nixpkgs.nixlore.dev>
In-Reply-To: <480323@nixpkgs.nixlore.dev>
References: <480323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480323#issuecomment-3983987829
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a particular reason why put in these weird values of `pname` and `version` instead of using `builtins.parseDrvName`? (which parses a name into pname + version)

I don't think there is a good reason for that, no. Using `parseDrvName` should be a better fallback indeed.
