From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abduco: fix version, use hash and configureFlags
Date: Thu, 11 Sep 2025 17:52:52 +0000
Message-ID: <442093.r3213038075@nixpkgs.nixlore.dev>
In-Reply-To: <442093@nixpkgs.nixlore.dev>
References: <442093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442093#pullrequestreview-3213038075
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we add an assert for `lib.isPath` `conf`?
