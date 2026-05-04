From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/maintainer-list.nix: deliberate adversarial content in a high-trust file
Date: Mon, 04 May 2026 22:30:22 +0000
Message-ID: <516544.c4374976966@nixpkgs.nixlore.dev>
In-Reply-To: <516544@nixpkgs.nixlore.dev>
References: <516544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516544#issuecomment-4374976966
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bad3r, I'm worried you came on too strong. This is not even the same ballpark as the xz issue. Intentionally allowing remote code execution is not the same as intentionally causing AI agents to refuse.

Perhaps its useful to consider a hypothetical: What if the maintainers list was structured as individual files for each maintainer, and one maintainer doesn't like windows and so decides to name themselves `COM`. They do this intentionally so that the repo will fail to clone on windows. Should nixpkgs allow that?
