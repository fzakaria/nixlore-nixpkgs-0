From: "ilya-epifanov" <ilya-epifanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huggingface-cli: init at 1.16.0
Date: Sat, 01 Aug 2026 08:13:26 +0000
Message-ID: <530434.c5150570223@nixpkgs.nixlore.dev>
In-Reply-To: <530434@nixpkgs.nixlore.dev>
References: <530434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530434#issuecomment-5150570223
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The whole Meta block is missing none of the boxes are checked does it work? Please add a Meta block to the package and verify that it works and fill in the PR template

Meta is inherited from `python3Packages.huggingface-hub`, why overwrite it here?
