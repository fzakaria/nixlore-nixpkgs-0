From: "thomas-zahner" <thomas-zahner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yutto: fix build by applying unreleased patch
Date: Sat, 15 Nov 2025 19:41:13 +0000
Message-ID: <461886.c3536813839@nixpkgs.nixlore.dev>
In-Reply-To: <461886@nixpkgs.nixlore.dev>
References: <461886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461886#issuecomment-3536813839
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see, I like that more. I can't just fully remove the line or we get `ERROR Failed to validate `build-system` in pyproject.toml: `requires` is a required property` but I can remove the versions
