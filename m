From: "takeaship" <takeaship@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apm-cli: 0.21.0 -> 0.29.0
Date: Thu, 03 Sep 2026 14:51:12 +0000
Message-ID: <558404.c5527572194@nixpkgs.nixlore.dev>
In-Reply-To: <558404@nixpkgs.nixlore.dev>
References: <558404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558404#issuecomment-5527572194
X-GitHub-Login: takeaship
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reviewed #559322 and incorporated two improvements from it here: using `pythonRemoveDeps` for `llm-github-models`, and dropping `tomli` since upstream only requires it on Python < 3.11. Thanks @fabaff!
