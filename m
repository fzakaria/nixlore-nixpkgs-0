From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: run all commands through a single FHS environment
Date: Wed, 12 Aug 2026 18:41:53 +0000
Message-ID: <551010.c5271213971@nixpkgs.nixlore.dev>
In-Reply-To: <551010@nixpkgs.nixlore.dev>
References: <551010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551010#issuecomment-5271213971
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change seems to only have the FHS version. I suppose I could just use the FHS version, but I'm not sure if I should since I don't need to. I think at one point we offered both the FHS & non-FHS packages.

Yes, `kiro-cli-unwrapped` is still there! This PR does not touch it. This PR aims to change only the FHS-wrapped package, because this is the one that presents three environments, one for each command.
