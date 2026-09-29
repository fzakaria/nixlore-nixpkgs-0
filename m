From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_3: remove as end of life
Date: Tue, 29 Sep 2026 17:37:31 +0000
Message-ID: <564269.c5895416932@nixpkgs.nixlore.dev>
In-Reply-To: <564269@nixpkgs.nixlore.dev>
References: <564269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564269#issuecomment-5895416932
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 26.05, especially with the fresh publication of CVEs today, should we mark vulnerable, or backport the same logical change?

Marking vulnerable would be better suited for the “stability” guarantees of the Stable branch, as in an attribute path can be expected to continue existing. It would, at the cost of opting into the vulnerability. External consumers would less inconvenienced that way.

A middle-ground may be to mark vulnerable, but apply the equivalent changes for the consumers.

Any thoughts?
