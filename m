From: "shomykohai" <shomykohai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: Init at 2.0.1/HEAD
Date: Thu, 02 Oct 2025 06:58:27 +0000
Message-ID: <447819.c3359456861@nixpkgs.nixlore.dev>
In-Reply-To: <447819@nixpkgs.nixlore.dev>
References: <447819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447819#issuecomment-3359456861
X-GitHub-Login: shomykohai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small note on the fact HEAD is being used instead of the release for whoever will review this PR

The tagged release in the repo (v2.0.1.freeze) is currently half broken and is too old to be used on modern chipsets (which takes up the majority of the use cases for this tool).
HEAD (which is what this PR uses in fact) is what everyone suggests using until a new release is available, even on other distributions.
