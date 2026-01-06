From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.123.5 -> 2.3.0
Date: Tue, 06 Jan 2026 18:17:28 +0000
Message-ID: <477422.c3715783261@nixpkgs.nixlore.dev>
In-Reply-To: <477422@nixpkgs.nixlore.dev>
References: <477422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477422#issuecomment-3715783261
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for becoming a maintainer and pushing n8n v2!

There are breaking changes documented in https://docs.n8n.io/2-0-breaking-changes/, I think a sentence with this link could be included in the release notes.
Also, for the NixOS module we could add warnings/assertions for deprecated environment variables like `QUEUE_WORKER_MAX_STALLED_COUNT` and `N8N_CONFIG_FILES`. Not entirely sure about this since it wasn't explicitly defined in the NixOS module and seems like this is not a common option to set.
