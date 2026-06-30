From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: make tree-sitter-grammars an overridable scope
Date: Tue, 30 Jun 2026 22:04:03 +0000
Message-ID: <537058.r4602070157@nixpkgs.nixlore.dev>
In-Reply-To: <537058@nixpkgs.nixlore.dev>
References: <537058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537058#pullrequestreview-4602070157
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand better on how it is structured, there was/is is scope, but it has no relationship to `allGrammars` and `grammars` so overrides don't actually do anything. Few observations and questions.
