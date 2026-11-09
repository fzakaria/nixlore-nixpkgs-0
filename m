From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage: enable on darwin, move to by-name
Date: Mon, 09 Nov 2026 10:25:51 +0000
Message-ID: <585360.c6737698455@nixpkgs.nixlore.dev>
In-Reply-To: <585360@nixpkgs.nixlore.dev>
References: <585360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585360#issuecomment-6737698455
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to keep garage_1 at least until branch off since it isn't even marked as eol on our stable branch. Package drops also don't actually require an release note entry. 🙈

Fair enough, I've brought garage_1 back. I did the move in the way discord-* did a while ago, where `garage_2/package.nix` has overridable version/hashes that `garage_1/package.nix` sets to 1.3.1
