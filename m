From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.argostranslate: modernize, update, and enable tests
Date: Thu, 19 Feb 2026 21:24:42 +0000
Message-ID: <491472.c3930164999@nixpkgs.nixlore.dev>
In-Reply-To: <491472@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472#issuecomment-3930164999
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO:

1. Merge this PR with with https://github.com/NixOS/nixpkgs/pull/491510
2. Update to argos-translate 1.11.0.
3. Drop the spacy requirement. It's still listed in `requirements.txt`, but it's definitely optional (https://github.com/argosopentech/argos-translate/blob/63b84ecb46c740c7a7c066d58636434d3e893ebf/argostranslate/sbd.py#L7-L11).
