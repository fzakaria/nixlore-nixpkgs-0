From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypothesis-jsonschema: init at 0.23.1
Date: Tue, 17 Feb 2026 13:28:42 +0000
Message-ID: <478136.c3914713655@nixpkgs.nixlore.dev>
In-Reply-To: <478136@nixpkgs.nixlore.dev>
References: <478136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478136#issuecomment-3914713655
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I suggested targeting PyPI over GitHub was I couldn't find any identifying information tying the releases (0.23.1) to a revision [fa38b03d8bb6f917ba749ef84ce1e4465d1e27cc](https://github.com/python-jsonschema/hypothesis-jsonschema/commit/fa38b03d8bb6f917ba749ef84ce1e4465d1e27cc). This makes it hard or impossible to check the validity of the revisions on this package as a reviewer, unless I am missing something.

Because of this maintainability problem caused when targeting GitHub, my personal opinion would be keep PyPI as the source and disable the tests instead. But maybe someone who knows this stuff better can chime in.
