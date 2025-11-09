From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xmlschema: 4.1.0 -> 4.2.0
Date: Sun, 09 Nov 2025 05:55:43 +0000
Message-ID: <452743.c3507555933@nixpkgs.nixlore.dev>
In-Reply-To: <452743@nixpkgs.nixlore.dev>
References: <452743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452743#issuecomment-3507555933
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@melvyn2 @sumnerevans @Ma27 @fadenb @mguentner @D4ndellion @NickCao @teutat3s You maintain the two packages that depend on pysaml2 (djangosml2 and matrix-synapse). Eventually xmlschema will have to be updated which breaks pysaml2 and thus your package. Please find a solution.
Note that updating pysaml2 to the latest version (as is done in https://github.com/NixOS/nixpkgs/pull/459972) does not help.
