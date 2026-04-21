From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Tue, 21 Apr 2026 13:43:08 +0000
Message-ID: <454333.c4289007810@nixpkgs.nixlore.dev>
In-Reply-To: <454333@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#issuecomment-4289007810
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should feel free to possibly refactor the structure later.

i think we should outline a list of possible enhancements, which will come later once this PR will get merged:
* validation of purl scheme (which requires easy to parse `spec` to determine the validation schema)
* manual enhancements / maintenance of data in case of fetchurl is used
* further fetcher support getting added (and missing data getting maintained by local ecosystem experts) - but this does not require stdenv changes
* ...
