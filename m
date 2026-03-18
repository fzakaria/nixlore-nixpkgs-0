From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prek: Declare runtime dependencies
Date: Wed, 18 Mar 2026 13:38:27 +0000
Message-ID: <500949.c4082637487@nixpkgs.nixlore.dev>
In-Reply-To: <500949@nixpkgs.nixlore.dev>
References: <500949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500949#issuecomment-4082637487
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update: We could add flags to the prek package to allow users to exclude dependencies they don't need. Something like `withPythonDependencies` etc, and/or a global `withAllDependencies` to get a minimal/full install.`

This approach of predefined, optional dependency groups is the cleanest IMO. It provides a good balance between package size and end-user customization. Additionally, the pattern is already common throughout nixpkgs so it should be familiar to any future contributors.
