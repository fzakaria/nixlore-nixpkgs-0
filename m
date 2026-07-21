From: "66HEX" <66HEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frame-media-converter: init at 0.31.1
Date: Tue, 21 Jul 2026 16:52:45 +0000
Message-ID: <541119.c5036711889@nixpkgs.nixlore.dev>
In-Reply-To: <541119@nixpkgs.nixlore.dev>
References: <541119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541119#issuecomment-5036711889
X-GitHub-Login: 66HEX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review. I rebased the PR onto the latest master and rewrote the history into two commits:

- maintainers: add 66hex

- frame-media-converter: init at 0.31.1

I also updated Frame to 0.31.1 and adjusted the source and Cargo hashes. The package builds successfully on aarch64-linux, all 672 enabled tests pass, and the updated GitHub checks are green
