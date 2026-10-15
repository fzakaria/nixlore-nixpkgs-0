From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.XMLTwig: fix cross-compiled xml_grep interpreter
Date: Thu, 15 Oct 2026 08:46:10 +0000
Message-ID: <574123.r5530442473@nixpkgs.nixlore.dev>
In-Reply-To: <574123@nixpkgs.nixlore.dev>
References: <574123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574123#pullrequestreview-5530442473
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, this PR seems a bit tricky to review, and a bit over-complicated:

- It includes a python based test that afaik checks what the shebang in a generated script it
- It reformats the entire `buildPerlPackage` block

Please keep changes discrete and reviewable.
